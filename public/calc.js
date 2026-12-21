/*
 * Motor de cálculo do orçamento.
 *
 * Portado fielmente do sistema FoxPro original (CUSTO.EXE), a partir do código
 * decompilado de ORCAME.SPX (tela de orçamento), HOT.SPX, TINTA.SPX, PLAST.SPX,
 * VERZIT.SPX e TABORC.SPX (mark-up). Os nomes dos campos (A01, A04, A13 ...)
 * são os mesmos do arquivo FICHAORC.DBF, para manter a rastreabilidade.
 *
 * Os valores são arredondados como o FoxPro faz ao gravar no campo
 * (ex.: A08 é N(8,0), os valores em R$ são N(13,2), A50 é N(13,4)).
 */
(function (root, factory) {
  if (typeof module === 'object' && module.exports) module.exports = factory();
  else root.Calc = factory();
})(typeof self !== 'undefined' ? self : this, function () {
  'use strict';

  // Arredondamento "meio para longe do zero", igual ao REPLACE do FoxPro.
  function rnd(v, d) {
    if (!isFinite(v)) return 0;
    const f = Math.pow(10, d);
    const s = v < 0 ? -1 : 1;
    return (s * Math.round(Math.abs(v) * f + 1e-9)) / f;
  }
  const n = (v) => (typeof v === 'number' && isFinite(v) ? v : parseFloat(v) || 0);
  const s = (v) => (v == null ? '' : String(v)).trim();
  const div = (a, b) => (b ? a / b : 0);
  // INT() do FoxPro: tolera o erro de ponto flutuante (ex.: 3449,99999999 -> 3450).
  const int = (v) => Math.floor(v + 1e-9);

  // Casas decimais de cada campo calculado (conforme estrutura do FICHAORC.DBF).
  const DEC = {
    A08: 0, A09: 0, A13: 2, A17: 2, A19: 2, A20: 2,
    A22: 2, A24: 2, A26: 2, A28: 2, A30: 2, A32: 2, A32A: 2, A32B: 2,
    A33: 2, A34: 2, A35: 2, A37A: 2, A38A: 2, A40A: 2, A41A: 2, A42A: 2,
    A43: 2, A46A: 2, A47: 2, GOFR1: 2, A48: 2, A49: 2, A50: 4, A51: 2, A52: 4,
  };

  // Tintas: [código, %, valor, descrição]
  const TINTAS = [
    ['A21', 'A21A', 'A22', 'TDS1'],
    ['A23', 'A23A', 'A24', 'TDS2'],
    ['A25', 'A25A', 'A26', 'TDS3'],
    ['A27', 'A27A', 'A28', 'TDS4'],
    ['A29', 'A29A', 'A30', 'TDS5'],
    ['A31', 'A31A', 'A32', 'TDS6'],
    ['A31B', 'A31C', 'A32A', 'TDS7'],
    ['A31D', 'A31E', 'A32B', 'TDS8'],
  ];

  // Itens que compõem o custo total (M49 no programa original).
  const ITENS_CUSTO = [
    'A13', 'A14', 'A15', 'A16', 'A17', 'A18', 'A19', 'A20',
    'A22', 'A24', 'A26', 'A28', 'A30', 'A32', 'A32A', 'A32B',
    'A33', 'A34', 'A35', 'A36', 'A37A', 'A38A', 'A39', 'A40A',
    'A41A', 'A42A', 'A43', 'A44', 'A46A', 'A47',
    // Gofragem: no sistema antigo era calculada mas ficava fora do custo; agora entra no preço.
    'GOFR1',
  ];

  // Parâmetros de produtividade da máquina (P1..P4), por tipo de máquina (MB)
  // e quantidade de folhas (A08). Valores fixos no programa original.
  // Máquina 1: KBA Rapida 105 (4 cores + verniz), que substituiu a monocolor.
  // P1 (impressão) é 10.000 folhas/hora (era 13.000 até 21/12/2026); P2..P4 (hot stamping, corte vinco, relevo)
  // continuam com as faixas do sistema antigo.
  const KBA_FOLHAS_HORA = 10000;
  const KBA_BATERIAS = 4;
  function produtividade(MB, A08) {
    let P = [0, 0, 0, 0];
    MB = n(MB); A08 = n(A08);
    if (MB === 1) {
      if (A08 < 3001) P = [KBA_FOLHAS_HORA, 1000, 800, 750];
      if (A08 < 6001 && A08 > 3000) P = [KBA_FOLHAS_HORA, 1200, 900, 850];
      if (A08 < 10001 && A08 > 6000) P = [KBA_FOLHAS_HORA, 1250, 930, 870];
      if (A08 < 20001 && A08 > 10000) P = [KBA_FOLHAS_HORA, 1350, 1000, 930];
      if (A08 > 20000) P = [KBA_FOLHAS_HORA, 1420, 1080, 1000];
    }
    if (MB === 2) {
      if (A08 < 5001) P = [6000, 1000, 800, 750];
      if (A08 < 10001 && A08 > 5000) P = [7000, 1200, 900, 850];
      if (A08 < 30001 && A08 > 10000) P = [7500, 1250, 930, 870];
      if (A08 > 30000) P = [8000, 1420, 1080, 1000];
    }
    return { P1: P[0], P2: P[1], P3: P[2], P4: P[3] };
  }
  // Nº de passadas: cores ÷ baterias da máquina, arredondado para cima.
  function passadasNaMaquina(cores, baterias) {
    const x = n(cores) / baterias;
    return x - int(x) > 1e-9 ? int(x) + 1 : int(x);
  }

  /*
   * Blocos de cálculo. Cada bloco declara os campos de que depende (deps)
   * e os que produz (out). Ao editar um campo, somente os blocos afetados são
   * recalculados (como os VALIDs da tela original); o botão "Ajuste"
   * recalcula tudo com os preços atuais.
   * ctx.mat(cod) -> registro de material/mão de obra (PCOME, DESC, ...)
   * ctx.verniz(cod), ctx.plastico(cod) -> {PCOM2, PCOMIN, DESC}
   */
  const preco = (ctx, cod) => {
    const m = ctx.mat(s(cod));
    return m ? n(m.PCOME) : 0;
  };
  // Quantidade com quebra, sem lâmina (usada em colagem, dobragem, etc.)
  const r4SemLamina = (o) => n(o.A04) * (n(o.A06) / 100 + 1);

  // Corte vinco, relevo e empacotamento: o "Ajuste" original usa o indicador
  // S/N gravado (A37, A38, A42); ao mudar a opção 1/2 na tela ele é atualizado.
  function flag(o, campoSN, campoOpcao, sujo) {
    if (sujo.has(campoOpcao) || !s(o[campoSN])) o[campoSN] = n(o[campoOpcao]) === 1 ? 'S' : 'N';
    return o[campoSN] === 'S';
  }

  const BLOCOS = [
    {
      id: 'quantidades',
      deps: ['A04', 'LAMI', 'A06', 'A07', 'A07A'],
      out: ['A08', 'A09'],
      run(o) {
        const R4 = n(o.A04) * n(o.LAMI) * (n(o.A06) / 100 + 1);
        const D8 = n(o.A07) * n(o.A07A);
        o.A08 = n(o.A07) ? rnd(R4 / n(o.A07), 0) : 0;
        o.A09 = D8 ? int(R4 / D8) + 1 : 0;
      },
    },
    {
      id: 'papel',
      deps: ['A10', 'A11A', 'A11B', 'A12', 'A09'],
      out: ['A13'],
      run(o, ctx) {
        const KG = (n(o.A11A) / 100) * (n(o.A11B) / 100) * (n(o.A12) / 1000) * n(o.A09);
        o.A13 = rnd(preco(ctx, o.A10) * KG, 2);
      },
    },
    {
      id: 'contato',
      deps: ['A17A', 'A17B', 'A17C', 'A04', 'A06'],
      out: ['A17', 'A35'],
      run(o, ctx) {
        const CM = n(o.A17B) * n(o.A17C) * n(o.A17A);
        o.A17 = rnd(CM * preco(ctx, '*21'), 2);
        // Corte guilhotina (*05) — calculado junto, como no VALID original.
        o.A35 = rnd(r4SemLamina(o) * preco(ctx, '*05'), 2);
      },
    },
    {
      id: 'impressao',
      deps: ['MB', 'A05', 'LAMI', 'A08'],
      out: ['A19', 'A20'],
      run(o, ctx) {
        const { P1 } = produtividade(o.MB, o.A08);
        const cores = n(o.A05) * n(o.LAMI);
        if (n(o.MB) === 1) {
          // KBA Rapida 105: 4 baterias de cor, então até 4 cores é 1 passada.
          o.A19 = rnd(cores * preco(ctx, '*01'), 2); // copiagem (uma chapa por cor)
          const passadas = passadasNaMaquina(cores, KBA_BATERIAS);
          let M20 = preco(ctx, '*02') * div(n(o.A08), P1) * passadas; // impressão
          M20 += preco(ctx, '*16') * passadas; // acerto
          o.A20 = rnd(M20, 2);
        } else {
          let XP5 = n(o.A08) / 30000;
          XP5 = XP5 - int(XP5) > 1e-9 ? int(XP5) + 1 : int(XP5);
          o.A19 = rnd(cores * preco(ctx, '*01B') * XP5, 2);
          // Bicolor: 2 cores por passada (4 cores = 2 passadas). O botão "Ajuste"
          // do sistema antigo somava 0,5 e cobrava 3 passadas; corrigido em dez/2026.
          const XX5 = passadasNaMaquina(cores, 2);
          let M20 = preco(ctx, '*02B') * div(n(o.A08), P1) * XX5;
          M20 += preco(ctx, '*16B') * XX5;
          o.A20 = rnd(M20, 2);
        }
      },
    },
    {
      id: 'tintas',
      deps: ['A11A', 'A11B', 'A09'].concat(...TINTAS.map((t) => [t[0], t[1]])),
      out: TINTAS.map((t) => t[2]),
      run(o, ctx) {
        const R = ((n(o.A11A) * n(o.A11B)) / 10000) * n(o.A09) / 450;
        for (const [cod, pct, val] of TINTAS) {
          o[val] = s(o[cod]) ? rnd(R * (n(o[pct]) / 100) * preco(ctx, o[cod]), 2) : 0;
        }
      },
    },
    {
      id: 'plastico',
      deps: ['PV', 'TIPO', 'FC1', 'FC2', 'A08'],
      out: ['A33', 'APV'],
      run(o, ctx) {
        const pv = n(o.PV);
        o.APV = pv === 1 ? 'P' : pv === 2 ? 'V' : pv === 3 ? '*' : ' ';
        if (pv === 1 || pv === 3) {
          const p = ctx.plastico(s(o.TIPO));
          const m2 = (n(o.FC1) * n(o.FC2)) / 10000;
          o.A33 = rnd(m2 * n(o.A08) * (p ? n(p.PCOM2) : 0), 2);
        } else o.A33 = 0;
      },
    },
    {
      id: 'verniz',
      deps: ['PV', 'TIPO1', 'A11A', 'A11B', 'A07A', 'A08'],
      out: ['A34'],
      run(o, ctx) {
        const pv = n(o.PV);
        if (pv === 2 || pv === 3) {
          const v = ctx.verniz(s(o.TIPO1));
          const pm2 = v ? n(v.PCOM2) : 0;
          const pmin = v ? n(v.PCOMIN) : 0;
          let unit = div((n(o.A11A) * n(o.A11B)) / 10000, n(o.A07A)) * pm2;
          if (!(unit > pmin)) unit = pmin;
          o.A34 = rnd(unit * (n(o.A08) / 1000), 2);
        } else o.A34 = 0;
      },
    },
    {
      id: 'colagem',
      deps: ['X40', 'A04', 'A06'],
      out: ['A40A'],
      run(o, ctx) {
        const x = n(o.X40);
        if (x === 2) o.A40A = rnd(r4SemLamina(o) * preco(ctx, '*08'), 2);
        else if (x === 3) o.A40A = rnd(r4SemLamina(o) * preco(ctx, '*08A'), 2);
        else o.A40A = 0;
      },
    },
    {
      id: 'corteVinco',
      deps: ['X37', 'MB', 'A08'],
      out: ['A37A', 'A37'],
      run(o, ctx, sujo) {
        if (flag(o, 'A37', 'X37', sujo)) {
          const { P3 } = produtividade(o.MB, o.A08);
          o.A37A = rnd(preco(ctx, '*06') * div(n(o.A08), P3) + preco(ctx, '*17'), 2);
        } else o.A37A = 0;
      },
    },
    {
      id: 'relevo',
      deps: ['X38', 'MB', 'A08'],
      out: ['A38A', 'A38'],
      run(o, ctx, sujo) {
        if (flag(o, 'A38', 'X38', sujo)) {
          const { P4 } = produtividade(o.MB, o.A08);
          o.A38A = rnd(preco(ctx, '*07') * div(n(o.A08), P4) + preco(ctx, '*18'), 2);
        } else o.A38A = 0;
      },
    },
    {
      id: 'cliche',
      deps: ['A39'],
      out: ['X39'],
      run(o) { o.X39 = n(o.A39) !== 0 ? 1 : 2; },
    },
    {
      id: 'carreto',
      deps: ['A36'],
      out: ['A43'],
      run(o, ctx) { o.A43 = rnd(preco(ctx, '*12'), 2); },
    },
    {
      id: 'dobragem',
      deps: ['X41', 'A04', 'A06'],
      out: ['A41A', 'A41'],
      run(o, ctx) {
        if (n(o.X41) === 1) { o.A41A = rnd(r4SemLamina(o) * preco(ctx, '*09'), 2); o.A41 = 'S'; }
        else { o.A41A = 0; o.A41 = 'N'; }
      },
    },
    {
      id: 'gofragem',
      deps: ['GOFR', 'A08'],
      out: ['GOFR1'],
      run(o, ctx) {
        o.GOFR1 = n(o.GOFR) === 1 ? rnd((n(o.A08) * preco(ctx, '*GF')) / 1000, 2) : 0;
      },
    },
    {
      id: 'empacotar',
      deps: ['X42', 'CODP', 'A04', 'A06'],
      out: ['A42A', 'A42', 'PDS2'],
      run(o, ctx, sujo) {
        if (flag(o, 'A42', 'X42', sujo)) {
          const m = s(o.CODP) ? ctx.mat(s(o.CODP)) : null;
          if (m) o.PDS2 = m.DESC;
          o.A42A = m ? rnd(r4SemLamina(o) * n(m.PCOME), 2) : 0;
        } else {
          o.A42A = 0;
          if (sujo.has('X42')) { o.CODP = ''; o.PDS2 = ''; }
        }
      },
    },
    {
      id: 'hotStamping',
      deps: ['HS', 'HT1', 'H1A', 'H1B', 'H2A', 'H2B', 'H3A', 'H3B', 'H4A', 'H4B', 'VEZ', 'A04', 'A08', 'MB'],
      out: ['A46', 'A46A', 'A47', 'A44'],
      run(o, ctx) {
        if (n(o.HS) !== 1) {
          o.A46A = 0; o.A47 = 0; o.A44 = 0; o.A46 = ''; o.HT1 = 0;
          return;
        }
        o.A46 = n(o.HT1) === 1 ? 'NACIONAL' : 'IMPORTADO';
        if (!n(o.H1A)) { o.A46A = 0; o.A47 = 0; return; }
        const area = n(o.H1A) * n(o.H1B) + n(o.H2A) * n(o.H2B) + n(o.H3A) * n(o.H3B) + n(o.H4A) * n(o.H4B);
        const HTA = div(n(o.A04), div(6000, area));
        o.A46A = rnd(HTA * preco(ctx, n(o.HT1) === 1 ? '*13' : '*15'), 2);
        const { P2 } = produtividade(o.MB, o.A08);
        const vezes = n(o.VEZ) || 1;
        const PED = div(n(o.A08), P2) * vezes;
        o.A47 = rnd(PED * preco(ctx, '*14') + preco(ctx, '*19'), 2);
      },
    },
  ];

  // Total: custo (A49), fator (A48), total de venda (A51), preço unitário (A50/A52).
  function totais(o, markup) {
    if (markup) o.A48 = rnd(n(markup.FAPRIPOR), 2);
    const M49 = ITENS_CUSTO.reduce((acc, k) => acc + n(o[k]), 0);
    o.A49 = rnd(M49, 2);
    const M51 = M49 * n(o.A48);
    o.A51 = rnd(M51, 2);
    o.A50 = rnd(div(M51, n(o.A04)), 4);
    o.A52 = o.A50;
    return o;
  }

  /**
   * Recalcula o orçamento.
   * @param {object} orc  registro do orçamento (é modificado e devolvido)
   * @param {object} ctx  {mat, verniz, plastico}
   * @param {string[]|null} alterados  campos editados; null = recalcula tudo (Ajuste)
   * @param {object} [markup] registro de mark-up do orçamento (FAPRIPOR)
   */
  function recalcular(orc, ctx, alterados, markup) {
    const sujo = new Set(alterados || []);
    for (const b of BLOCOS) {
      if (alterados === null || b.deps.some((d) => sujo.has(d))) {
        b.run(orc, ctx, sujo);
        b.out.forEach((f) => sujo.add(f));
      }
    }
    return totais(orc, markup);
  }

  // Mark-up "Fator s/ Preço de Venda" (TABORC.SPX).
  function calcularMarkup(m) {
    for (const i of [1, 2, 3, 4]) if (!n(m['COND' + i])) m['COND' + i] = n(m['CONDPAG' + i]);
    const dias = [1, 2, 3, 4].map((i) => n(m['CONDPAG' + i]));
    const qtd = dias.filter((d) => d !== 0).length;
    const desp = qtd ? (dias.reduce((a, b) => a + b, 0) / qtd) * (n(m.DESFI30DD) / 30) : 0;
    m.DESFIPRIPO = m.DESFISEGPO = m.DESFITERPO = rnd(desp, 2);
    const linha = (pre, lucro, tot, fa, desf) => {
      const t = [1, 2, 3, 4].reduce((a, i) => a + n(m[pre + i]), 0) + n(m[desf]) + n(m[lucro]);
      m[tot] = rnd(t, 2);
      const xa = 100 - m[tot];
      m[fa] = xa !== 0 ? rnd(100 / xa, 2) : 0;
    };
    linha('PRIPORC', 'LUCPRIPOR', 'TOTPRIPOR', 'FAPRIPOR', 'DESFIPRIPO');
    linha('SEGPORC', 'LUCSEGPOR', 'TOTSEGPOR', 'FASEGPOR', 'DESFISEGPO');
    linha('TERPORC', 'LUCTERPOR', 'TOTTERPOR', 'FATERPOR', 'DESFITERPO');
    return m;
  }

  // Valores iniciais de um orçamento novo (como o botão "Novo" do original).
  function novoOrcamento(numero, hoje) {
    const o = { A02: numero, ADT: hoje, LAMI: 1, MB: 1, PV: 2, HS: 2, X40: 1, X38: 2, X42: 2, X37: 2, X39: 2, X41: 2, GOFR: 2, APROVA: 2, APV: 'V' };
    return o;
  }

  return { rnd, DEC, TINTAS, ITENS_CUSTO, BLOCOS, produtividade, passadasNaMaquina, KBA_FOLHAS_HORA, recalcular, totais, calcularMarkup, novoOrcamento };
});
