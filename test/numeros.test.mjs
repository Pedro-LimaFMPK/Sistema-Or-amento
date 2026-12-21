// Testes da leitura de números e CNPJ digitados na tela.
import { test } from 'node:test';
import assert from 'node:assert/strict';
import { parseNum, parseInteiro, soDigitos, formatarCnpj } from '../src/numeros.js';

test('quantidade com ponto de milhar', () => {
  assert.equal(parseInteiro('30.000'), 30000);
  assert.equal(parseInteiro('10.000'), 10000);
  assert.equal(parseInteiro('1.250.000'), 1250000);
  assert.equal(parseInteiro('5000'), 5000);
  assert.equal(parseInteiro(''), 0);
});

test('valores em reais', () => {
  assert.equal(parseNum('1.234,56'), 1234.56);
  assert.equal(parseNum('1234,56'), 1234.56);
  assert.equal(parseNum('1234.56'), 1234.56);
  assert.equal(parseNum('abc'), 0);
});

test('CNPJ com ou sem pontuação', () => {
  assert.equal(soDigitos('12.345.678/0001-90'), '12345678000190');
  assert.equal(formatarCnpj('12345678000190'), '12.345.678/0001-90');
  assert.equal(formatarCnpj('12.345.678/0001-90'), '12.345.678/0001-90');
  assert.equal(formatarCnpj('12345678901'), '123.456.789-01');
  assert.equal(formatarCnpj('00123'), '00123');
});
