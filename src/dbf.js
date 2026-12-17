// Leitor de arquivos DBF (dBASE III / FoxPro 2.x) no navegador.
// O FoxPro para Windows grava os textos em Windows-1252.
const dec = new TextDecoder('windows-1252');
const latin = new TextDecoder('latin1');

export function lerDBF(buffer) {
  const d = new Uint8Array(buffer);
  const v = new DataView(buffer);
  const total = v.getUint32(4, true);
  const cab = v.getUint16(8, true);
  const tamReg = v.getUint16(10, true);
  const campos = [];
  for (let p = 32; d[p] !== 0x0d && p < cab; p += 32) {
    const nome = latin.decode(d.subarray(p, p + 11)).split('\0')[0];
    campos.push({ nome, tipo: String.fromCharCode(d[p + 11]), tam: d[p + 16] });
  }
  const regs = [];
  for (let i = 0; i < total; i++) {
    const ini = cab + i * tamReg;
    if (ini + tamReg > d.length) break;
    if (d[ini] === 0x2a) continue; // registro excluído (*)
    const r = {};
    let o = ini + 1;
    for (const c of campos) {
      const bruto = d.subarray(o, o + c.tam);
      o += c.tam;
      if (c.tipo === 'N' || c.tipo === 'F') {
        const n = parseFloat(latin.decode(bruto).trim());
        r[c.nome] = Number.isFinite(n) ? n : 0;
      } else if (c.tipo === 'C' || c.tipo === 'D') {
        r[c.nome] = dec.decode(bruto).replace(/[\s\0]+$/, '');
      } else if (c.tipo === 'L') {
        r[c.nome] = /[TtYy]/.test(latin.decode(bruto));
      } // M (memo) e G (OLE) não são importados
    }
    regs.push(r);
  }
  return { campos, regs };
}
