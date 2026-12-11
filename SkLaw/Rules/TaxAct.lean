/-!
# SkLaw.Rules.TaxAct: Slovak income tax allowances, rates and child bonus

Substantive formalisation of *Zákon o dani z príjmov* (`595/2003 Z. z.`),
based on the official Slov-Lex consolidated text in
`data/raw/2003/595.html`. Scope — the four core computational subsystems:

1. Personal and spousal non-taxable allowances (§ 11 ods. 2–3).
2. The four-tier progressive personal income tax and the 15 % SZČO regime
   (§ 15 písm. a) body 1–3).
3. The three-tier corporate income tax (§ 15 písm. b) bod 1).
4. The child tax bonus (*daňový bonus*): monthly amounts, the § 33 ods. 6
   percentage cap table, and the § 33 ods. 7 settlement mechanics.

## Units: making every statutory multiplier exact

All amounts are exact integers; there is no floating point anywhere.

- Every monetary amount (tax bases, incomes, revenues, taxes, bonuses) is
  in **euro cents**.
- The parameter `zm` is the statutory subsistence minimum (*platné
  životné minimum*, § 11 ods. 2: the amount valid on 1 January of the tax
  period) measured in **units of 10 euro cents**. Writing `zmCents` for
  the same amount in cents, we have `zmCents = 10 * zm`, i.e. this
  parameterisation is exact whenever `zmCents` is a multiple of 10 cents.
  Every one-decimal statutory multiplier then becomes an exact integer
  number of cents:

  | statute | multiplier × `zmCents` | in cents, via `zm` |
  |---------|--------------------------|--------------------|
  | 91.8    | `918 * zm`               | `918 * zm`       |
  | 154.8   | `1548 * zm`              | `1548 * zm`      |
  | 212.4   | `2124 * zm`              | `2124 * zm`      |
  | 264.0   | `2640 * zm`              | `2640 * zm`      |
  | 21.0    | `210 * zm`               | `210 * zm`       |
  | 19.2    | `192 * zm`               | `192 * zm`       |
  | 51.6    | `516 * zm`               | `516 * zm`       |
  | 70.8    | `708 * zm`               | `708 * zm`       |

  The only remaining divisions are the statutory "one third of the tax
  base" clawback of § 11 ods. 2 písm. b) and ods. 3 písm. b)
  (`base / 3`, floor to the cent) and the percentage rates of § 15 and
  § 33 ods. 6 (floor to the cent). At the statutory thresholds the thirds
  are exact — `918 = 3 * 306`, `1548 = 3 * 516`, `2124 = 3 * 708` — which
  is precisely the continuity the theorems below prove.

- For a subsistence minimum given directly in euro cents, the wrappers
  `personalAllowanceCents` and `progressivePitCents` apply the scaled
  definitions to `zmCents / 10` (floor). They agree with the statutory
  formulae whenever `zmCents % 10 = 0`.

Concrete boundary tests use the round illustrative value `zm = 2800`,
i.e. 280.00 € in 10-cent units, so that every 2026-style threshold is a
round number of cents (91.8 × 280 € = 25,704.00 €, etc.). No claim is
made that 280.00 € is the official amount for any particular year; the
general theorems hold for every `zm`.

Core Lean only, no Mathlib.
-/

namespace SkLaw.Rules.TaxAct

/-! ## 1. Non-taxable allowances (§ 11 ods. 2–3) -/

/-- Personal non-taxable part of the tax base (*nezdaniteľná časť základu
dane na daňovníka*), § 11 ods. 2, in euro cents.

- § 11 ods. 2 písm. a): if the tax base does not exceed `91.8 * zm`, the
  allowance is `21.0 * zm`.
- § 11 ods. 2 písm. b): above that, the allowance is the excess of
  `51.6 * zm` over one third of the tax base, floored at zero (the
  saturating `Nat` subtraction below is exactly that floor).

`zm` is the January-1 subsistence minimum in 10-cent units (see the
module documentation); `base` is in euro cents. -/
def personalAllowance (zm base : Nat) : Nat :=
  if base ≤ 918 * zm then 210 * zm
  else 516 * zm - base / 3

/-- Spousal non-taxable part of the tax base (*nezdaniteľná časť základu
dane na manželku (manžela)*), § 11 ods. 3, in euro cents: the statutory
ceiling minus the spouse's own income (*vlastný príjem*), saturating at
zero.

- Ceiling, § 11 ods. 3 písm. a): if the taxpayer's base does not exceed
  `154.8 * zm`, the ceiling is `19.2 * zm`.
- Ceiling, § 11 ods. 3 písm. b): above that, the ceiling is the excess of
  `70.8 * zm` over one third of the taxpayer's base, floored at zero.

The result is the ceiling minus `spouseIncome` (§ 11 ods. 3 písm. a)
bod 2 and písm. b) bod 2); the saturating `Nat` subtraction gives the
statutory zero when the spouse's income reaches the ceiling (písm. a)
bod 3). Eligibility conditions of § 11 ods. 4 (spouse living in the
household, caring for a child, etc.) are outside this module. -/
def spousalAllowance (zm base spouseIncome : Nat) : Nat :=
  (if base ≤ 1548 * zm then 192 * zm else 708 * zm - base / 3) - spouseIncome

/-- Euro-cent wrapper for `personalAllowance`: `zmCents` is the
subsistence minimum in euro cents, floored to a multiple of 10 cents via
`zmCents / 10`. Exact whenever `zmCents % 10 = 0`. -/
def personalAllowanceCents (zmCents base : Nat) : Nat :=
  personalAllowance (zmCents / 10) base

/-- Continuity of the personal allowance at `91.8 * zm` (§ 11 ods. 2):
`51.6 - 91.8 / 3 = 21.0`, so the flat amount of písm. a) and the tapering
amount of písm. b) agree exactly at the threshold, and one cent above the
threshold (in the scaled units here: `+3` cents of base, one third of
which is exactly 1 cent) the allowance has fallen by exactly 1 cent. -/
theorem personalAllowance_continuous_at_918 (zm : Nat) :
    personalAllowance zm (918 * zm) = 210 * zm ∧
    516 * zm - (918 * zm) / 3 = 210 * zm ∧
    personalAllowance zm (918 * zm + 3) = 210 * zm - 1 := by
  refine ⟨?_, by omega, ?_⟩
  · unfold personalAllowance
    rw [if_pos (Nat.le_refl _)]
  · unfold personalAllowance
    rw [if_neg (by omega)]
    omega

/-- The personal allowance reaches `0` at `154.8 * zm` — since
`154.8 / 3 = 51.6` — and stays at `0` above (§ 11 ods. 2 písm. b), last
sentence: "ak táto suma je nižšia ako nula, … rovná nule"). `154.8 * zm`
is exactly the start of the 25 % bracket of § 15 písm. a) bod 1b). -/
theorem personalAllowance_zero_at_1548 (zm : Nat) :
    personalAllowance zm (1548 * zm) = 0 ∧
    ∀ base : Nat, 1548 * zm ≤ base → personalAllowance zm base = 0 := by
  have hgen : ∀ base : Nat, 1548 * zm ≤ base → personalAllowance zm base = 0 := by
    intro base hb
    unfold personalAllowance
    by_cases h : base ≤ 918 * zm
    · rw [if_pos h]; omega
    · rw [if_neg h]; omega
  exact ⟨hgen _ (Nat.le_refl _), hgen⟩

/-- The personal allowance is monotonically non-increasing in the tax
base: flat up to `91.8 * zm`, then tapering by one third of the base. -/
theorem personalAllowance_antitone {zm a b : Nat} (h : a ≤ b) :
    personalAllowance zm b ≤ personalAllowance zm a := by
  unfold personalAllowance
  by_cases hb : b ≤ 918 * zm <;> by_cases ha : a ≤ 918 * zm <;>
    simp only [hb, ha, if_true, if_false] <;> omega

/-- Slope of the personal phase-out (§ 11 ods. 2 písm. b)): inside the
taper region, with both bases divisible by 3 so the thirds are exact,
adding `Δ` to the gross base increases the base net of the personal
allowance by `4 / 3 * Δ` — the extra `1 / 3 * Δ` is the allowance clawed
back. Stated in integers: `3 * (net increase) = 4 * Δ`. -/
theorem personalAllowance_phaseout_slope {zm b Δ : Nat}
    (hlo : 918 * zm < b) (hhi : b + Δ ≤ 1548 * zm)
    (hb : b % 3 = 0) (hΔ : Δ % 3 = 0) :
    3 * ((b + Δ) - personalAllowance zm (b + Δ)) =
      3 * (b - personalAllowance zm b) + 4 * Δ := by
  have e1 : personalAllowance zm b = 516 * zm - b / 3 := by
    unfold personalAllowance
    rw [if_neg (by omega)]
  have e2 : personalAllowance zm (b + Δ) = 516 * zm - (b + Δ) / 3 := by
    unfold personalAllowance
    rw [if_neg (by omega)]
  rw [e1, e2]
  omega

/-- Continuity of the spousal ceiling at `154.8 * zm` (§ 11 ods. 3):
`70.8 - 154.8 / 3 = 19.2`, so the písm. a) ceiling `19.2 * zm` and the
písm. b) ceiling agree exactly at the threshold, for every spouse
income. -/
theorem spousalAllowance_continuous_at_1548 (zm spouseIncome : Nat) :
    spousalAllowance zm (1548 * zm) spouseIncome = 192 * zm - spouseIncome ∧
    708 * zm - (1548 * zm) / 3 = 192 * zm := by
  refine ⟨?_, by omega⟩
  unfold spousalAllowance
  rw [if_pos (Nat.le_refl _)]

/-- The spousal allowance reaches `0` at `212.4 * zm` — since
`212.4 / 3 = 70.8` — and stays at `0` above, for every spouse income
(§ 11 ods. 3 písm. b) bod 1–2). `212.4 * zm` is exactly the start of the
30 % bracket of § 15 písm. a) bod 1c). -/
theorem spousalAllowance_zero_at_2124 (zm : Nat) :
    (∀ spouseIncome : Nat, spousalAllowance zm (2124 * zm) spouseIncome = 0) ∧
    ∀ (base spouseIncome : Nat), 2124 * zm ≤ base →
      spousalAllowance zm base spouseIncome = 0 := by
  have hgen : ∀ (base spouseIncome : Nat), 2124 * zm ≤ base →
      spousalAllowance zm base spouseIncome = 0 := by
    intro base spouseIncome hb
    unfold spousalAllowance
    by_cases h : base ≤ 1548 * zm
    · rw [if_pos h]; omega
    · rw [if_neg h]; omega
  exact ⟨fun spouseIncome => hgen _ spouseIncome (Nat.le_refl _), hgen⟩

/-- The spousal allowance is non-increasing in the taxpayer's tax base:
flat ceiling up to `154.8 * zm`, then tapering by one third of the base
(§ 11 ods. 3). -/
theorem spousalAllowance_antitone_base {zm a b spouseIncome : Nat} (h : a ≤ b) :
    spousalAllowance zm b spouseIncome ≤ spousalAllowance zm a spouseIncome := by
  unfold spousalAllowance
  by_cases hb : b ≤ 1548 * zm <;> by_cases ha : a ≤ 1548 * zm <;>
    simp only [hb, ha, if_true, if_false] <;> omega

/-- The spousal allowance is non-increasing in the spouse's own income:
every extra cent of spouse income reduces the allowance by one cent
until it saturates at zero (§ 11 ods. 3 písm. a) bod 2–3). -/
theorem spousalAllowance_antitone_spouseIncome {zm base i j : Nat} (h : i ≤ j) :
    spousalAllowance zm base j ≤ spousalAllowance zm base i :=
  Nat.sub_le_sub_left h _

/-- Slope of the spousal phase-out (§ 11 ods. 3 písm. b) bod 1): inside
the taper region, with a zero-income spouse and both bases divisible by
3, adding `Δ` to the gross base increases the base net of the spousal
allowance by `4 / 3 * Δ`. Stated in integers: `3 * (net increase) =
4 * Δ`. -/
theorem spousalAllowance_phaseout_slope {zm b Δ : Nat}
    (hlo : 1548 * zm < b) (hhi : b + Δ ≤ 2124 * zm)
    (hb : b % 3 = 0) (hΔ : Δ % 3 = 0) :
    3 * ((b + Δ) - spousalAllowance zm (b + Δ) 0) =
      3 * (b - spousalAllowance zm b 0) + 4 * Δ := by
  have e1 : spousalAllowance zm b 0 = 708 * zm - b / 3 := by
    unfold spousalAllowance
    rw [if_neg (by omega), Nat.sub_zero]
  have e2 : spousalAllowance zm (b + Δ) 0 = 708 * zm - (b + Δ) / 3 := by
    unfold spousalAllowance
    rw [if_neg (by omega), Nat.sub_zero]
  rw [e1, e2]
  omega

/-! ## 2. Progressive personal income tax (§ 15 písm. a) body 1 and 3) -/

/-- One hundred times the exact (unfloored) progressive tax: the
slice-weighted sum of § 15 písm. a) bod 1a)–1d) (and, for an SZČO above
the revenue threshold, bod 3a)–3d) with the same rates and thresholds),

- 19 % on the slice up to and including `154.8 * zm` (bod 1a),
- 25 % on the slice above `154.8 * zm` up to and including
  `212.4 * zm` (bod 1b),
- 30 % on the slice above `212.4 * zm` up to and including
  `264.0 * zm` (bod 1c),
- 35 % on the slice above `264.0 * zm` (bod 1d).

Keeping the numerator separate makes the marginal-rate comparisons
below exact integer statements, with no rounding anywhere. -/
def pitNumerator (zm base : Nat) : Nat :=
  19 * min base (1548 * zm)
    + 25 * (min base (2124 * zm) - min base (1548 * zm))
    + 30 * (min base (2640 * zm) - min base (2124 * zm))
    + 35 * (base - min base (2640 * zm))

/-- Progressive personal income tax in euro cents (§ 15 písm. a) bod 1,
resp. bod 3 above the SZČO revenue threshold): the exact slice tax
floored to the cent, `pitNumerator zm base / 100`. -/
def progressivePit (zm base : Nat) : Nat :=
  pitNumerator zm base / 100

/-- Euro-cent wrapper for `progressivePit`: `zmCents` is the
subsistence minimum in euro cents, floored to a multiple of 10 cents
via `zmCents / 10`. Exact whenever `zmCents % 10 = 0`. -/
def progressivePitCents (zmCents base : Nat) : Nat :=
  progressivePit (zmCents / 10) base

/-- Every slice is taxed at between 19 % and 35 %, so the exact
numerator lies between `19 * base` and `35 * base`. -/
theorem pitNumerator_bounds (zm base : Nat) :
    19 * base ≤ pitNumerator zm base ∧ pitNumerator zm base ≤ 35 * base := by
  refine ⟨?_, ?_⟩ <;> unfold pitNumerator <;> omega

/-- The progressive tax is monotonically non-decreasing in the tax
base (§ 15 písm. a) bod 1): each statutory slice can only grow. -/
theorem progressivePit_mono {zm a b : Nat} (h : a ≤ b) :
    progressivePit zm a ≤ progressivePit zm b := by
  have hm : pitNumerator zm a ≤ pitNumerator zm b := by
    unfold pitNumerator
    omega
  unfold progressivePit
  exact Nat.div_le_div_right hm

/-- Lower bound: the floored tax is at least 19 % of the base, floored
to the cent (§ 15 písm. a) bod 1a) — the lowest slice rate). -/
theorem progressivePit_lower_bound (zm base : Nat) :
    19 * base / 100 ≤ progressivePit zm base := by
  unfold progressivePit
  exact Nat.div_le_div_right (pitNumerator_bounds zm base).1

/-- Upper bound: the floored tax is at most 35 % of the base, floored to
the cent (§ 15 písm. a) bod 1d) — the top slice rate); in particular the
tax never exceeds the whole base. -/
theorem progressivePit_upper_bound (zm base : Nat) :
    progressivePit zm base ≤ 35 * base / 100 ∧ progressivePit zm base ≤ base := by
  have h2 : progressivePit zm base ≤ 35 * base / 100 := by
    unfold progressivePit
    exact Nat.div_le_div_right (pitNumerator_bounds zm base).2
  exact ⟨h2, by omega⟩

/-- Inside the first bracket the exact numerator is simply `19 * base`
(§ 15 písm. a) bod 1a). -/
theorem pitNumerator_of_le_1548 {zm base : Nat} (h : base ≤ 1548 * zm) :
    pitNumerator zm base = 19 * base := by
  unfold pitNumerator
  omega

/-- Inside the second bracket the exact numerator is the first-bracket
amount plus 25 % of the excess over `154.8 * zm` (bod 1a–1b). -/
theorem pitNumerator_of_1548_2124 {zm base : Nat}
    (h1 : 1548 * zm < base) (h2 : base ≤ 2124 * zm) :
    pitNumerator zm base = 19 * (1548 * zm) + 25 * (base - 1548 * zm) := by
  unfold pitNumerator
  omega

/-- Exact continuity at all three brackets: at `154.8 * zm`, `212.4 * zm`
and `264.0 * zm` the tax computed from either side agrees (§ 15 písm. a)
bod 1a–1d); the values are the cumulative slice sums. -/
theorem progressivePit_continuous_at_brackets (zm : Nat) :
    progressivePit zm (1548 * zm) = 19 * (1548 * zm) / 100 ∧
    progressivePit zm (2124 * zm) =
      (19 * (1548 * zm) + 25 * (576 * zm)) / 100 ∧
    progressivePit zm (2640 * zm) =
      (19 * (1548 * zm) + 25 * (576 * zm) + 30 * (516 * zm)) / 100 := by
  refine ⟨?_, ?_, ?_⟩ <;> unfold progressivePit pitNumerator <;> omega

/-- Personal phase-out effective rate (§ 11 ods. 2 písm. b) with
§ 15 písm. a) bod 1a): between `91.8 * zm` and `154.8 * zm` the net base
`base - personalAllowance` grows by `4 / 3 * Δ` for an increase `Δ` of
the gross base (bases divisible by 3, so the thirds are exact), and the
exact tax on it grows at 19 % of that increase. Hence the effective
marginal rate is `19 % * 4 / 3 = 25⅓ %` — in integers,
`25 * Δ < (exact tax increase)`, a strictly stronger marginal burden
than the 25 % statutory marginal rate just above `154.8 * zm`
(bod 1b). -/
theorem phaseout_effective_rate_exceeds_25pct {zm b Δ : Nat}
    (hΔ : 0 < Δ) (hlo : 918 * zm < b) (hhi : b + Δ ≤ 1548 * zm)
    (hb : b % 3 = 0) (hΔ3 : Δ % 3 = 0) :
    (25 : Int) * (Δ : Int) <
        (pitNumerator zm ((b + Δ) - personalAllowance zm (b + Δ)) : Int)
          - (pitNumerator zm (b - personalAllowance zm b) : Int) ∧
    3 * (((b + Δ) - personalAllowance zm (b + Δ) : Nat) : Int)
        - 3 * ((b - personalAllowance zm b : Nat) : Int) = 4 * (Δ : Int) := by
  have hslope := personalAllowance_phaseout_slope hlo hhi hb hΔ3
  have hnet1 : b - personalAllowance zm b ≤ 1548 * zm := by omega
  have hnet2 : (b + Δ) - personalAllowance zm (b + Δ) ≤ 1548 * zm := by omega
  have e1 := pitNumerator_of_le_1548 hnet1
  have e2 := pitNumerator_of_le_1548 hnet2
  refine ⟨by omega, by omega⟩

/-- Spousal phase-out effective rate (§ 11 ods. 3 písm. b) bod 1 with
§ 15 písm. a) bod 1b): for a zero-income spouse, in the region where the
gross base is above `169.2 * zm` (so the net base
`base - spousalAllowance` is itself in the second bracket,
`154.8 * zm < net ≤ 212.4 * zm`) and at most `212.4 * zm`, the net base
grows by `4 / 3 * Δ` and the exact tax on it grows at 25 % of that
increase. The effective marginal rate is therefore
`25 % * 4 / 3 = 33⅓ %` — in integers, `30 * Δ < (exact tax increase)`,
strictly exceeding the 30 % statutory marginal rate above
`212.4 * zm` (bod 1c). -/
theorem spousal_phaseout_effective_rate_exceeds_30pct {zm b Δ : Nat}
    (hΔ : 0 < Δ) (hlo : 1692 * zm < b) (hhi : b + Δ ≤ 2124 * zm)
    (hb : b % 3 = 0) (hΔ3 : Δ % 3 = 0) :
    (30 : Int) * (Δ : Int) <
        (pitNumerator zm ((b + Δ) - spousalAllowance zm (b + Δ) 0) : Int)
          - (pitNumerator zm (b - spousalAllowance zm b 0) : Int) ∧
    3 * (((b + Δ) - spousalAllowance zm (b + Δ) 0 : Nat) : Int)
        - 3 * ((b - spousalAllowance zm b 0 : Nat) : Int) = 4 * (Δ : Int) := by
  have hslope := spousalAllowance_phaseout_slope (by omega) hhi hb hΔ3
  have e1 : spousalAllowance zm b 0 = 708 * zm - b / 3 := by
    unfold spousalAllowance
    rw [if_neg (by omega), Nat.sub_zero]
  have e2 : spousalAllowance zm (b + Δ) 0 = 708 * zm - (b + Δ) / 3 := by
    unfold spousalAllowance
    rw [if_neg (by omega), Nat.sub_zero]
  have hnet1lo : 1548 * zm < b - spousalAllowance zm b 0 := by
    rw [e1]; omega
  have hnet1hi : b - spousalAllowance zm b 0 ≤ 2124 * zm := by omega
  have hnet2lo : 1548 * zm < (b + Δ) - spousalAllowance zm (b + Δ) 0 := by
    rw [e2]; omega
  have hnet2hi : (b + Δ) - spousalAllowance zm (b + Δ) 0 ≤ 2124 * zm := by omega
  have n1 := pitNumerator_of_1548_2124 hnet1lo hnet1hi
  have n2 := pitNumerator_of_1548_2124 hnet2lo hnet2hi
  refine ⟨by omega, by omega⟩

/-! ## 3. SZČO 15 % regime and corporate tax (§ 15 písm. a) bod 2–3,
písm. b) bod 1) -/

/-- Tax of a self-employed person (*SZČO*, § 15 písm. a)), in euro
cents, floored to the cent:

- bod 2: revenue (*zdaniteľné príjmy (výnosy)* under § 6 ods. 1–2) up
  to and including 100,000 € (`10_000_000` cents) — flat 15 % of the
  tax base;
- bod 3: revenue above 100,000 € — the full progressive schedule
  `progressivePit` (bod 3a–3d, same brackets as bod 1). -/
def szcoTax (zm revenue taxableBase : Nat) : Nat :=
  if revenue ≤ 10_000_000 then 15 * taxableBase / 100
  else progressivePit zm taxableBase

/-- Below the threshold the SZČO pays the flat 15 % (§ 15 písm. a)
bod 2). -/
theorem szcoTax_of_le_100k {zm revenue base : Nat} (h : revenue ≤ 10_000_000) :
    szcoTax zm revenue base = 15 * base / 100 := by
  unfold szcoTax
  rw [if_pos h]

/-- Above the threshold the SZČO pays the progressive schedule
(§ 15 písm. a) bod 3). -/
theorem szcoTax_of_gt_100k {zm revenue base : Nat} (h : 10_000_000 < revenue) :
    szcoTax zm revenue base = progressivePit zm base := by
  unfold szcoTax
  rw [if_neg (by omega)]

/-- The SZČO cliff at 100,000 € (§ 15 písm. a) bod 2 vs. bod 3):
crossing the revenue threshold by one cent (100,000.00 € →
100,000.01 €) replaces the flat 15 % on the entire tax base by the
progressive schedule, whose lowest rate is 19 % — so for any tax base
of at least 100 cents the tax strictly increases. (For smaller bases
the cent floor can hide the jump; the exact numerator comparison
`15 * base < 19 * base ≤ pitNumerator` holds for every positive base.) -/
theorem szco_cliff_100k (zm : Nat) {base : Nat} (hbase : 100 ≤ base) :
    szcoTax zm 10_000_000 base < szcoTax zm 10_000_001 base := by
  rw [szcoTax_of_le_100k (Nat.le_refl _), szcoTax_of_gt_100k (by omega)]
  have h := progressivePit_lower_bound zm base
  omega

/-- Corporate rate tier (§ 15 písm. b) bod 1), in percent:

- bod 1a: revenue up to and including 100,000 € (`10_000_000` cents)
  — 10 %;
- bod 1b: revenue above 100,000 € and up to and including
  5,000,000 € (`500_000_000` cents) — 21 %;
- bod 1c: revenue above 5,000,000 € — 24 %. -/
def corpTaxRatePct (revenueCents : Nat) : Nat :=
  if revenueCents ≤ 10_000_000 then 10
  else if revenueCents ≤ 500_000_000 then 21
  else 24

/-- Corporate income tax in euro cents (§ 15 písm. b) bod 1): the tax
base times the tier rate, floored to the cent. -/
def corpTaxCents (revenueCents taxBaseCents : Nat) : Nat :=
  taxBaseCents * corpTaxRatePct revenueCents / 100

/-- First corporate tier: revenue up to 100,000 € pays 10 %
(§ 15 písm. b) bod 1a). -/
theorem corpTaxRatePct_of_le_100k {r : Nat} (h : r ≤ 10_000_000) :
    corpTaxRatePct r = 10 := by
  unfold corpTaxRatePct
  rw [if_pos h]

/-- Middle corporate tier: revenue above 100,000 € up to 5,000,000 €
pays 21 % (§ 15 písm. b) bod 1b). -/
theorem corpTaxRatePct_of_100k_5m {r : Nat}
    (h1 : 10_000_000 < r) (h2 : r ≤ 500_000_000) :
    corpTaxRatePct r = 21 := by
  unfold corpTaxRatePct
  rw [if_neg (by omega), if_pos h2]

/-- Top corporate tier: revenue above 5,000,000 € pays 24 %
(§ 15 písm. b) bod 1c). -/
theorem corpTaxRatePct_of_gt_5m {r : Nat} (h : 500_000_000 < r) :
    corpTaxRatePct r = 24 := by
  unfold corpTaxRatePct
  rw [if_neg (by omega), if_neg (by omega)]

/-- The corporate rate is monotonically non-decreasing in revenue:
10 % → 21 % → 24 % (§ 15 písm. b) bod 1a–1c). -/
theorem corpTaxRatePct_mono {a b : Nat} (h : a ≤ b) :
    corpTaxRatePct a ≤ corpTaxRatePct b := by
  unfold corpTaxRatePct
  by_cases ha1 : a ≤ 10_000_000 <;> by_cases hb1 : b ≤ 10_000_000 <;>
    by_cases ha2 : a ≤ 500_000_000 <;> by_cases hb2 : b ≤ 500_000_000 <;>
    simp only [ha1, hb1, ha2, hb2, if_true, if_false] <;> omega

/-- Corporate tax is monotonically non-decreasing in the tax base for
fixed revenue (§ 15 písm. b) bod 1). -/
theorem corpTax_mono_base {rev a b : Nat} (h : a ≤ b) :
    corpTaxCents rev a ≤ corpTaxCents rev b := by
  unfold corpTaxCents
  exact Nat.div_le_div_right (Nat.mul_le_mul_right _ h)

/-- The corporate cliff at 100,000 € (§ 15 písm. b) bod 1a vs. 1b):
crossing the revenue threshold by one cent (100,000.00 € →
100,000.01 €) raises the rate on the entire tax base from 10 % to
21 % — the tax more than doubles (for a base of at least 100 cents,
past the cent floor). -/
theorem corp_cliff_100k {base : Nat} (hbase : 100 ≤ base) :
    corpTaxCents 10_000_000 base < corpTaxCents 10_000_001 base ∧
    2 * corpTaxCents 10_000_000 base < corpTaxCents 10_000_001 base := by
  have e1 : corpTaxRatePct 10_000_000 = 10 := corpTaxRatePct_of_le_100k (Nat.le_refl _)
  have e2 : corpTaxRatePct 10_000_001 = 21 :=
    corpTaxRatePct_of_100k_5m (by omega) (by omega)
  unfold corpTaxCents
  rw [e1, e2]
  refine ⟨by omega, by omega⟩

/-- The corporate cliff at 5,000,000 € (§ 15 písm. b) bod 1b vs. 1c):
crossing the revenue threshold by one cent (5,000,000.00 € →
5,000,000.01 €) raises the rate on the entire tax base from 21 % to
24 % (for a base of at least 100 cents, past the cent floor). -/
theorem corp_cliff_5m {base : Nat} (hbase : 100 ≤ base) :
    corpTaxCents 500_000_000 base < corpTaxCents 500_000_001 base := by
  have e1 : corpTaxRatePct 500_000_000 = 21 :=
    corpTaxRatePct_of_100k_5m (by omega) (Nat.le_refl _)
  have e2 : corpTaxRatePct 500_000_001 = 24 := corpTaxRatePct_of_gt_5m (by omega)
  unfold corpTaxCents
  rw [e1, e2]
  omega

/-! ## 4. Child tax bonus (§ 33 ods. 1, 6, 7) -/

/-- Monthly child tax bonus in euro (§ 33 ods. 1): 100 for a child
younger than 15, 50 from 15 up to (but excluding) 18, and 0 from 18.
This is the per-month amount; twelve times it is the annual nominal
bonus fed into `appliedChildBonus`. -/
def monthlyChildBonusEur (ageYears : Nat) : Nat :=
  if ageYears < 15 then 100
  else if ageYears < 18 then 50
  else 0

/-- The monthly bonus is non-increasing in the child's age, with cliffs
at 15 (100 → 50) and at 18 (50 → 0) (§ 33 ods. 1) — see
`boundary_monthlyChildBonus` for the exact values at ages 14, 15, 17
and 18. -/
theorem monthlyChildBonus_antitone {a b : Nat} (h : a ≤ b) :
    monthlyChildBonusEur b ≤ monthlyChildBonusEur a := by
  unfold monthlyChildBonusEur
  by_cases hb15 : b < 15 <;> by_cases ha15 : a < 15 <;>
    by_cases hb18 : b < 18 <;> by_cases ha18 : a < 18 <;>
    simp only [hb15, ha15, hb18, ha18, if_true, if_false] <;> omega

/-- Percentage cap on the claimed child bonus (§ 33 ods. 6), as a
function of the number of dependent children: 0 children → 0 %,
then 29, 36, 43, 50, 57 % for 1–5 children, and 64 % for 6 or more.
The table is `22 + 7 * k` percent for `1 ≤ k ≤ 6`, then flat. -/
def bonusCapPct (numChildren : Nat) : Nat :=
  if numChildren = 0 then 0
  else if numChildren ≤ 6 then 22 + 7 * numChildren
  else 64

/-- For 1 to 6 children the cap is `22 + 7 * k` percent (§ 33 ods. 6
table: 29, 36, 43, 50, 57, 64); from 6 children on it stays at 64 %. -/
theorem bonusCapPct_closed_form {k : Nat} (h1 : 1 ≤ k) :
    (k ≤ 6 → bonusCapPct k = 22 + 7 * k) ∧ (6 ≤ k → bonusCapPct k = 64) := by
  constructor
  · intro hk
    unfold bonusCapPct
    rw [if_neg (by omega), if_pos hk]
  · intro hk
    unfold bonusCapPct
    by_cases hk6 : k ≤ 6
    · rw [if_neg (by omega), if_pos hk6]
      omega
    · rw [if_neg (by omega), if_neg hk6]

/-- The cap percentage is monotonically non-decreasing in the number
of children (§ 33 ods. 6): each further child up to the sixth raises
the cap by 7 percentage points. -/
theorem bonusCapPct_mono {a b : Nat} (h : a ≤ b) :
    bonusCapPct a ≤ bonusCapPct b := by
  unfold bonusCapPct
  by_cases ha0 : a = 0 <;> by_cases hb0 : b = 0 <;>
    by_cases ha6 : a ≤ 6 <;> by_cases hb6 : b ≤ 6 <;>
    simp only [ha0, hb0, ha6, hb6, if_true, if_false] <;> omega

/-- The cap never exceeds 64 % (§ 33 ods. 6, last row). -/
theorem bonusCapPct_le_64 (k : Nat) : bonusCapPct k ≤ 64 := by
  unfold bonusCapPct
  by_cases h0 : k = 0 <;> by_cases h6 : k ≤ 6 <;>
    simp only [h0, h6, if_true, if_false] <;> omega

/-- Applied child bonus in euro cents (§ 33 ods. 6): the nominal bonus
(12 × the monthly amount for the children in question) capped at the
statutory percentage of the tax base (from employment
§ 5, self-employment § 6 ods. 1–2, or both), floored to the cent. -/
def appliedChildBonus (nominalBonus taxBase numChildren : Nat) : Nat :=
  min nominalBonus (taxBase * bonusCapPct numChildren / 100)

/-- The applied bonus never exceeds the nominal bonus. -/
theorem appliedChildBonus_le_nominal (nominalBonus taxBase numChildren : Nat) :
    appliedChildBonus nominalBonus taxBase numChildren ≤ nominalBonus := by
  unfold appliedChildBonus
  omega

/-- The applied bonus never exceeds the § 33 ods. 6 percentage cap. -/
theorem appliedChildBonus_le_cap (nominalBonus taxBase numChildren : Nat) :
    appliedChildBonus nominalBonus taxBase numChildren ≤
      taxBase * bonusCapPct numChildren / 100 := by
  unfold appliedChildBonus
  omega

/-- Settlement of computed tax against the applied bonus
(§ 33 ods. 7): if the bonus does not exceed the tax, the remainder is
tax due and there is no refund; if the bonus exceeds the tax, the tax
due is zero and the taxpayer is paid out the difference (the refund,
following the overpayment procedure). Returns `(taxDue, refund)`,
both in euro cents. -/
def netTaxSettlement (computedTax appliedBonus : Nat) : Nat × Nat :=
  if appliedBonus ≤ computedTax then (computedTax - appliedBonus, 0)
  else (0, appliedBonus - computedTax)

/-- Bonus within the tax: tax due is the remainder, refund zero
(§ 33 ods. 7, first sentence). -/
theorem netTaxSettlement_of_bonus_le {computedTax appliedBonus : Nat}
    (h : appliedBonus ≤ computedTax) :
    netTaxSettlement computedTax appliedBonus = (computedTax - appliedBonus, 0) := by
  unfold netTaxSettlement
  rw [if_pos h]

/-- Bonus above the tax: tax due zero, the excess is refunded
(§ 33 ods. 7, second sentence). -/
theorem netTaxSettlement_of_bonus_gt {computedTax appliedBonus : Nat}
    (h : computedTax < appliedBonus) :
    netTaxSettlement computedTax appliedBonus = (0, appliedBonus - computedTax) := by
  unfold netTaxSettlement
  rw [if_neg (by omega)]

/-- Conservation at settlement (§ 33 ods. 7): tax due minus refund
reconstructs computed tax minus applied bonus exactly, and the two
never coexist — at most one of due and refund is positive. -/
theorem netTaxSettlement_conservation (computedTax appliedBonus : Nat) :
    ((netTaxSettlement computedTax appliedBonus).1 : Int)
        - ((netTaxSettlement computedTax appliedBonus).2 : Int)
      = (computedTax : Int) - (appliedBonus : Int) ∧
    ((netTaxSettlement computedTax appliedBonus).1 = 0 ∨
      (netTaxSettlement computedTax appliedBonus).2 = 0) := by
  by_cases h : appliedBonus ≤ computedTax
  · rw [netTaxSettlement_of_bonus_le h]
    exact ⟨by dsimp only; omega, by dsimp only; exact Or.inr rfl⟩
  · rw [netTaxSettlement_of_bonus_gt (by omega)]
    exact ⟨by dsimp only; omega, by dsimp only; exact Or.inl rfl⟩

/-! ## 5. Concrete boundary tests (`by decide`)

All tests use the round illustrative value `zm = 2800` (280.00 € in
10-cent units), so the thresholds are: `91.8 * zm` = 2,570,400 cents
(25,704.00 €), `154.8 * zm` = 4,334,400 (43,344.00 €), `212.4 * zm` =
5,947,200 (59,472.00 €), `264.0 * zm` = 7,392,000 (73,920.00 €). -/

/-- Personal allowance at the 91.8 and 154.8 thresholds, and just above
154.8 (§ 11 ods. 2): 588,000 cents (= 21.0 × 280 €) at 91.8×, one cent
less 3 cents of base later, and 0 from 154.8× on. -/
theorem boundary_personalAllowance_2026 :
    personalAllowance 2800 2570400 = 588000 ∧
    personalAllowance 2800 2570403 = 587999 ∧
    personalAllowance 2800 4334400 = 0 ∧
    personalAllowance 2800 4334403 = 0 := by
  decide

/-- Spousal allowance at the 154.8 and 212.4 thresholds (§ 11 ods. 3):
the 19.2× ceiling (537,600), exhausted by equal spouse income, and 0
from 212.4× on. -/
theorem boundary_spousalAllowance_2026 :
    spousalAllowance 2800 4334400 0 = 537600 ∧
    spousalAllowance 2800 4334400 537600 = 0 ∧
    spousalAllowance 2800 5947200 0 = 0 ∧
    spousalAllowance 2800 2570400 100000 = 437600 := by
  decide

/-- Progressive tax at the three bracket thresholds (§ 15 písm. a)
bod 1a–1c) for `zm = 2800`: 823,536 at 154.8×, 1,226,736 at 212.4×,
1,660,176 at 264.0×; also 0 at base 0. -/
theorem boundary_progressivePit_2026 :
    progressivePit 2800 4334400 = 823536 ∧
    progressivePit 2800 5947200 = 1226736 ∧
    progressivePit 2800 7392000 = 1660176 ∧
    progressivePit 2800 0 = 0 := by
  decide

/-- SZČO at the 100,000 € revenue boundary (§ 15 písm. a) bod 2 vs.
bod 3), tax base 100,000.00 €: 1,500,000 at 15 % just below, 2,572,976
under the progressive schedule one cent of revenue above. -/
theorem boundary_szcoTax_2026 :
    szcoTax 2800 10000000 10000000 = 1500000 ∧
    szcoTax 2800 10000001 10000000 = 2572976 := by
  decide

/-- Corporate rate at both revenue boundaries (§ 15 písm. b) bod 1):
10 % at 100,000.00 €, 21 % one cent above; 21 % at 5,000,000.00 €,
24 % one cent above. -/
theorem boundary_corpTaxRatePct :
    corpTaxRatePct 10000000 = 10 ∧ corpTaxRatePct 10000001 = 21 ∧
    corpTaxRatePct 500000000 = 21 ∧ corpTaxRatePct 500000001 = 24 := by
  decide

/-- Corporate tax across both cliffs, tax base equal to the boundary
revenue (§ 15 písm. b) bod 1): more than doubles at 100,000 €, and
rises from 105,000,000 to 120,000,000 cents at 5,000,000 €. -/
theorem boundary_corpTax_2026 :
    corpTaxCents 10000000 10000000 = 1000000 ∧
    corpTaxCents 10000001 10000000 = 2100000 ∧
    corpTaxCents 500000000 500000000 = 105000000 ∧
    corpTaxCents 500000001 500000000 = 120000000 := by
  decide

/-- Monthly bonus at the age cliffs (§ 33 ods. 1): 100 at 14, 50 at 15
and 17, 0 at 18 (euro per month). -/
theorem boundary_monthlyChildBonus :
    monthlyChildBonusEur 14 = 100 ∧ monthlyChildBonusEur 15 = 50 ∧
    monthlyChildBonusEur 17 = 50 ∧ monthlyChildBonusEur 18 = 0 := by
  decide

/-- The § 33 ods. 6 cap table for 0 to 7 children: 0, 29, 36, 43, 50,
57, 64, 64 percent. -/
theorem boundary_bonusCapPct :
    bonusCapPct 0 = 0 ∧ bonusCapPct 1 = 29 ∧ bonusCapPct 2 = 36 ∧
    bonusCapPct 3 = 43 ∧ bonusCapPct 4 = 50 ∧ bonusCapPct 5 = 57 ∧
    bonusCapPct 6 = 64 ∧ bonusCapPct 7 = 64 := by
  decide

/-- Bonus application and settlement (§ 33 ods. 6–7): nominal bonus
below the cap passes through, the cap binds above it, and settlement
splits into due xor refund. -/
theorem boundary_netTaxSettlement :
    appliedChildBonus 120000 1000000 2 = 120000 ∧
    appliedChildBonus 999999999 1000000 2 = 360000 ∧
    netTaxSettlement 100000 30000 = (70000, 0) ∧
    netTaxSettlement 30000 100000 = (0, 70000) := by
  decide

/-- The 100,000 € corporate cliff destroys net profit (tax base =
revenue): one cent more revenue drops after-tax revenue from
9,000,000 to 7,900,001 cents (§ 15 písm. b) bod 1a vs. 1b). -/
theorem boundary_corp_cliff_100k_net_drop :
    10000001 - corpTaxCents 10000001 10000001 <
    10000000 - corpTaxCents 10000000 10000000 := by
  decide

/-- The 5,000,000 € corporate cliff destroys net profit (tax base =
revenue): one cent more revenue drops after-tax revenue from
395,000,000 to 380,000,001 cents (§ 15 písm. b) bod 1b vs. 1c). -/
theorem boundary_corp_cliff_5m_net_drop :
    500000001 - corpTaxCents 500000001 500000001 <
    500000000 - corpTaxCents 500000000 500000000 := by
  decide

/-- The SZČO cliff destroys net income (base = revenue, `zm = 2800`):
one cent more revenue above 100,000 € drops after-tax income from
8,500,000 to 7,427,025 cents (§ 15 písm. a) bod 2 vs. bod 3). -/
theorem boundary_szco_cliff_net_drop :
    10000001 - szcoTax 2800 10000001 10000001 <
    10000000 - szcoTax 2800 10000000 10000000 := by
  decide

/-- Euro-cent wrappers at a subsistence minimum of 280.00 €
(`zmCents = 28000`, `zmCents / 10 = 2800`): the same boundary values
as the scaled definitions. -/
theorem boundary_centsWrappers_2026 :
    personalAllowanceCents 28000 2570400 = 588000 ∧
    progressivePitCents 28000 4334400 = 823536 := by
  decide

end SkLaw.Rules.TaxAct
