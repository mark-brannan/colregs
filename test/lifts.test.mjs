import { test } from 'node:test';
import assert from 'node:assert/strict';
import { lifts } from '../scripts/lifts.mjs';

// The lifts data/operations.json names; the fixture bindings exercise them
// case by case, these pin what no fixture case states.

const fact = { 'fact:propulsion': 'propulsion:power' };
const situation = (pairGeo) => ({ self: { fact }, other: { fact }, pair: { geo: pairGeo } });
const detectedOf = (pairGeo) => lifts.circumstancesOf(situation(pairGeo)).others[0].detected;

test('lifts: circumstancesOf leaves an absent geo:in_sight absent, with no detected', () => {
  const other = lifts.circumstancesOf(situation({ 'geo:range_m': 1852 })).others[0];
  assert.ok(!('detected' in other));
  assert.equal(other.range_nm, 1);
});

test('lifts: circumstancesOf reads geo:in_sight true as visual and false as radar', () => {
  assert.deepEqual(detectedOf({ 'geo:in_sight': true }), { visual: true });
  assert.deepEqual(detectedOf({ 'geo:in_sight': false }), { radar: true });
});
