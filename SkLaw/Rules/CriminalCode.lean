/-!
# SkLaw.Rules.CriminalCode: offence classes, recidivism floors,
# extraordinary reduction, aggregate sentence, damage thresholds

Substantive formalisation of *Trestný zákon* (`300/2005 Z. z.`), based on
the official Slov-Lex consolidated text in `data/raw/2005/300.html`.

Scope: § 10 and § 11 (classes of criminal offences, *prečin* and *zločin*),
§ 38 ods. 3, 4 and 6 (raised lower bound on repeat offending, *opätovné
spáchanie*), § 39 ods. 3 písm. a)–e) (floors on extraordinary reduction of
the sentence, *mimoriadne zníženie trestu*), § 41 ods. 1 and 2 (aggregate
sentence, *úhrnný trest*, and the one-third asperation principle), and
§ 125 ods. 1 (statutory damage thresholds).

Out of scope, noted here so the functions below are not over-read: the
*nepatrná závažnosť* (negligible gravity) proviso of § 10 ods. 2; the
non-application rule of § 38 ods. 5 (concurrent raised aggregate sentence)
and the exclusion in § 38 ods. 6 for ranges stating only twenty-five years
or life imprisonment; § 39 ods. 1, 2, 4 and 5 (grounds and plea-agreement
thirds) and písm. f) (non-custodial floors); § 41 ods. 3–4 and §§ 42–43
(continuing offences, cumulative and further sentences); and § 125 ods. 2
(the at-least-small-damage default where the special part states no amount).

Modelling choices. Prison durations are exact whole months (`1 year = 12
months`, so `5 years = 60 months`, `10 years = 120 months`, `15 years = 180
months`, `20 years = 240 months`, `25 years = 300 months`); damage amounts
are exact whole euros. Classification in § 1 takes the mental element and
the statutory imprisonment range as given; whether a concrete act satisfies
a special-part offence definition is a separate question.

Core Lean only, no Mathlib.
-/

namespace SkLaw.Rules.CriminalCode

/-- Mental element (*zavinenie*): negligent (*z nedbanlivosti*) or
intentional (*úmyselný*). See § 10 ods. 1 and § 11 ods. 1. -/
inductive MensRea where
  | negligent
  | intentional
  deriving DecidableEq, Repr

/-- Class of a criminal offence: *prečin* (§ 10), *zločin* (§ 11 ods. 1),
or *obzvlášť závažný zločin* (especially serious felony, § 11 ods. 3).
See § 9: „Trestný čin je prečin a zločin.“ -/
inductive OffenseClass where
  | precin
  | zlocin
  | obzvlastZavaznyZlocin
  deriving DecidableEq, Repr

/-- Severity rank of an offence class, used only to state monotonicity:
`precin` (0) ranks below `zlocin` (1), which ranks below
`obzvlastZavaznyZlocin` (2). -/
def OffenseClass.rank : OffenseClass → Nat
  | .precin => 0
  | .zlocin => 1
  | .obzvlastZavaznyZlocin => 2

/-- Classify an offence from its mental element and the statutory
imprisonment range `[minMonths, maxMonths]` (in months).

§ 10 ods. 1: „Prečin je a) trestný čin spáchaný z nedbanlivosti alebo
b) úmyselný trestný čin, za ktorý tento zákon v osobitnej časti ustanovuje
trest odňatia slobody s hornou hranicou trestnej sadzby neprevyšujúcou päť
rokov.“

§ 11 ods. 1: „Zločin je úmyselný trestný čin, za ktorý tento zákon
v osobitnej časti ustanovuje trest odňatia slobody s hornou hranicou
trestnej sadzby prevyšujúcej päť rokov.“

§ 11 ods. 3: „Zločin, za ktorý tento zákon ustanovuje trest odňatia slobody
s dolnou hranicou trestnej sadzby najmenej desať rokov, sa považuje za
obzvlášť závažný.“ -/
def classifyOffense (mr : MensRea) (minMonths maxMonths : Nat) : OffenseClass :=
  match mr with
  | .negligent => .precin
  | .intentional =>
      if maxMonths ≤ 60 then .precin
      else if minMonths ≥ 120 then .obzvlastZavaznyZlocin
      else .zlocin

theorem negligent_always_precin (minMonths maxMonths : Nat) :
    classifyOffense .negligent minMonths maxMonths = .precin :=
  rfl

theorem obzvlastZavazny_implies_intentional_and_bounds (mr : MensRea)
    (minMonths maxMonths : Nat)
    (h : classifyOffense mr minMonths maxMonths = .obzvlastZavaznyZlocin) :
    mr = .intentional ∧ 60 < maxMonths ∧ 120 ≤ minMonths := by
  cases mr with
  | negligent => simp [classifyOffense] at h
  | intentional =>
      simp only [classifyOffense] at h
      split at h <;> (try split at h) <;> simp_all <;> omega

theorem classifyOffense_partition (mr : MensRea) (minMonths maxMonths : Nat) :
    (classifyOffense mr minMonths maxMonths = .precin ∨
      classifyOffense mr minMonths maxMonths = .zlocin ∨
      classifyOffense mr minMonths maxMonths = .obzvlastZavaznyZlocin) ∧
    ¬ (classifyOffense mr minMonths maxMonths = .precin ∧
      classifyOffense mr minMonths maxMonths = .zlocin) ∧
    ¬ (classifyOffense mr minMonths maxMonths = .precin ∧
      classifyOffense mr minMonths maxMonths = .obzvlastZavaznyZlocin) ∧
    ¬ (classifyOffense mr minMonths maxMonths = .zlocin ∧
      classifyOffense mr minMonths maxMonths = .obzvlastZavaznyZlocin) := by
  cases mr <;> simp only [classifyOffense] <;> (try split) <;> (try split) <;>
    (try split) <;> simp

theorem classifyOffense_mono_max (mr : MensRea) (minMonths maxMonths₁ maxMonths₂ : Nat)
    (h : maxMonths₁ ≤ maxMonths₂) :
    (classifyOffense mr minMonths maxMonths₁).rank ≤
      (classifyOffense mr minMonths maxMonths₂).rank := by
  cases mr with
  | negligent => simp [classifyOffense]
  | intentional =>
      simp only [classifyOffense] <;> (try split) <;> (try split) <;> (try split) <;>
        (try split) <;> (try split) <;> (try split) <;>
        simp only [OffenseClass.rank] <;> omega

/-- Lower bound (`dolná hranica`) after the repeat-offending increase of
§ 38, for a statutory range `[lo, hi]` in months.

§ 38 ods. 3: „Pri opätovnom spáchaní zločinu sa zvyšuje dolná hranica
zákonom ustanovenej trestnej sadzby o jednu tretinu.“

§ 38 ods. 4: „Pri opätovnom spáchaní obzvlášť závažného zločinu sa zvyšuje
dolná hranica zákonom ustanovenej trestnej sadzby o jednu polovicu;
v takom prípade sa ustanovenie odseku 3 nepoužije.“

§ 38 ods. 6: „Zvýšenie dolnej hranice trestnej sadzby podľa odsekov 3 a 4
sa vykoná iba v rámci zákonom ustanovenej trestnej sadzby; základom na
zvýšenie trestnej sadzby je rozdiel medzi hornou a dolnou hranicou zákonom
ustanovenej trestnej sadzby.“

A *prečin* takes no increase, so its floor stays at `lo`. Divisions are
whole-month truncating divisions, which is what keeps the raised floor
inside the statutory range. -/
def recidivismAdjustedFloor (cls : OffenseClass) (lo hi : Nat) : Nat :=
  match cls with
  | .precin => lo
  | .zlocin => lo + (hi - lo) / 3
  | .obzvlastZavaznyZlocin => lo + (hi - lo) / 2

theorem recidivismAdjustedFloor_ge_lo (cls : OffenseClass) (lo hi : Nat) :
    lo ≤ recidivismAdjustedFloor cls lo hi := by
  cases cls <;> simp [recidivismAdjustedFloor]

theorem recidivismAdjustedFloor_le_hi (cls : OffenseClass) (lo hi : Nat)
    (h : lo ≤ hi) :
    recidivismAdjustedFloor cls lo hi ≤ hi := by
  cases cls with
  | precin => simp [recidivismAdjustedFloor, h]
  | zlocin =>
      simp only [recidivismAdjustedFloor]
      have hd : (hi - lo) / 3 ≤ hi - lo := Nat.div_le_self _ _
      omega
  | obzvlastZavaznyZlocin =>
      simp only [recidivismAdjustedFloor]
      have hd : (hi - lo) / 2 ≤ hi - lo := Nat.div_le_self _ _
      omega

theorem recidivism_oz_ge_zlocin_ge_precin (lo hi : Nat) (_h : lo ≤ hi) :
    recidivismAdjustedFloor .precin lo hi ≤
        recidivismAdjustedFloor .zlocin lo hi ∧
      recidivismAdjustedFloor .zlocin lo hi ≤
        recidivismAdjustedFloor .obzvlastZavaznyZlocin lo hi := by
  simp only [recidivismAdjustedFloor]
  constructor <;> omega

/-- Lowest sentence (in months) allowed under extraordinary reduction
(*mimoriadne zníženie trestu*), § 39 ods. 3. `isExtremeCatA` marks the
písm. a) offences; `statutoryMinMonths` is the statutory lower bound.

§ 39 ods. 3 písm. a): the court must not impose „trest odňatia slobody
kratší ako dvadsať rokov, ak je páchateľ odsúdený za trestný čin úkladnej
vražby podľa § 144 ods. 3, genocídia podľa § 418 ods. 3, teroristického
útoku podľa § 419 ods. 2, neľudskosti podľa § 425 ods. 2 alebo vojnového
bezprávia podľa § 433 ods. 2“.

Písm. b): „kratší ako osem rokov, ak je … dolná hranica … aspoň pätnásť
rokov“. Písm. c): „kratší ako päť rokov, ak je … dolná hranica … aspoň
desať rokov“. Písm. d): „kratší ako dva roky, ak je … dolná hranica …
aspoň päť rokov“. Písm. e): „kratší ako šesť mesiacov, ak je … dolná
hranica … menej ako päť rokov“. -/
def extraordinaryReductionFloorMonths (isExtremeCatA : Bool)
    (statutoryMinMonths : Nat) : Nat :=
  match isExtremeCatA with
  | true => 240
  | false =>
      if statutoryMinMonths ≥ 180 then 96
      else if statutoryMinMonths ≥ 120 then 60
      else if statutoryMinMonths ≥ 60 then 24
      else 6

theorem extraordinaryFloor_ge_six_months (isExtremeCatA : Bool)
    (statutoryMinMonths : Nat) :
    6 ≤ extraordinaryReductionFloorMonths isExtremeCatA statutoryMinMonths := by
  cases isExtremeCatA <;> simp only [extraordinaryReductionFloorMonths] <;>
    (try split) <;> (try split) <;> (try split) <;> omega

theorem extraordinaryFloor_le_240 (isExtremeCatA : Bool)
    (statutoryMinMonths : Nat) :
    extraordinaryReductionFloorMonths isExtremeCatA statutoryMinMonths ≤ 240 := by
  cases isExtremeCatA <;> simp only [extraordinaryReductionFloorMonths] <;>
    (try split) <;> (try split) <;> (try split) <;> omega

theorem extraordinaryFloor_mono (isExtremeCatA : Bool) {a b : Nat} (h : a ≤ b) :
    extraordinaryReductionFloorMonths isExtremeCatA a ≤
      extraordinaryReductionFloorMonths isExtremeCatA b := by
  cases isExtremeCatA <;> simp only [extraordinaryReductionFloorMonths] <;>
    (try split) <;> (try split) <;> (try split) <;> (try split) <;> (try split) <;>
    (try split) <;> omega

theorem extraordinaryFloor_strictly_below_statutory (statutoryMinMonths : Nat)
    (h : 12 ≤ statutoryMinMonths) :
    extraordinaryReductionFloorMonths false statutoryMinMonths <
      statutoryMinMonths := by
  simp only [extraordinaryReductionFloorMonths] <;> (try split) <;> (try split) <;>
    (try split) <;> omega

/-- Lower bound of the aggregate sentence (*úhrnný trest*) for two
concurrent offences: the higher of the two lower bounds.

§ 41 ods. 1, last sentence: „Ak sú dolné hranice trestných sadzieb trestov
odňatia slobody rôzne, je dolnou hranicou úhrnného trestu najvyššia z nich.“ -/
def aggregateFloor (lo₁ lo₂ : Nat) : Nat :=
  max lo₁ lo₂

/-- Upper bound of the aggregate sentence for two concurrent offences.
`hi₁` and `hi₂` are the two statutory upper bounds (in months);
`asperationApplies` marks the § 41 ods. 2 case.

§ 41 ods. 2: „Ak súd ukladá úhrnný trest odňatia slobody za dva alebo viac
úmyselných trestných činov, z ktorých aspoň jeden je zločinom, spáchaných
dvoma alebo viacerými skutkami, zvyšuje sa horná hranica trestnej sadzby
odňatia slobody trestného činu z nich najprísnejšie trestného o jednu
tretinu. Horná hranica zvýšenej trestnej sadzby nesmie prevyšovať
dvadsaťpäť rokov.“

So with asperation the ceiling is the higher `hi` raised by one third,
capped at 25 years (300 months); without it, the ceiling is the higher
`hi` itself (§ 41 ods. 1: the court sentences under the provision for the
most serious of the concurrent offences). -/
def aggregateCeiling (hi₁ hi₂ : Nat) (asperationApplies : Bool) : Nat :=
  match asperationApplies with
  | true => min 300 (max hi₁ hi₂ + max hi₁ hi₂ / 3)
  | false => max hi₁ hi₂

theorem aggregateFloor_ge_both (lo₁ lo₂ : Nat) :
    lo₁ ≤ aggregateFloor lo₁ lo₂ ∧ lo₂ ≤ aggregateFloor lo₁ lo₂ :=
  ⟨Nat.le_max_left _ _, Nat.le_max_right _ _⟩

theorem aggregateCeiling_ge_max (hi₁ hi₂ : Nat) (asperationApplies : Bool)
    (h : max hi₁ hi₂ ≤ 300) :
    max hi₁ hi₂ ≤ aggregateCeiling hi₁ hi₂ asperationApplies := by
  cases asperationApplies with
  | false => simp [aggregateCeiling]
  | true =>
      simp only [aggregateCeiling]
      exact Nat.le_min.mpr ⟨h, Nat.le_add_right _ _⟩

theorem aggregateCeiling_asperation_le_25yr (hi₁ hi₂ : Nat) :
    aggregateCeiling hi₁ hi₂ true ≤ 300 := by
  simp only [aggregateCeiling]
  exact Nat.min_le_left _ _

theorem aggregateCeiling_asperation_ge_base (hi₁ hi₂ : Nat)
    (h : max hi₁ hi₂ ≤ 300) :
    max hi₁ hi₂ ≤ aggregateCeiling hi₁ hi₂ true := by
  simp only [aggregateCeiling]
  exact Nat.le_min.mpr ⟨h, Nat.le_add_right _ _⟩

theorem aggregate_valid_range (lo₁ hi₁ lo₂ hi₂ : Nat)
    (h₁ : lo₁ ≤ hi₁) (h₂ : lo₂ ≤ hi₂) (hc₁ : hi₁ ≤ 300) (hc₂ : hi₂ ≤ 300)
    (asperationApplies : Bool) :
    aggregateFloor lo₁ lo₂ ≤ aggregateCeiling hi₁ hi₂ asperationApplies := by
  have hmax : max lo₁ lo₂ ≤ max hi₁ hi₂ :=
    Nat.max_le.mpr ⟨Nat.le_trans h₁ (Nat.le_max_left _ _),
      Nat.le_trans h₂ (Nat.le_max_right _ _)⟩
  have hc : max hi₁ hi₂ ≤ 300 := Nat.max_le.mpr ⟨hc₁, hc₂⟩
  exact Nat.le_trans hmax (aggregateCeiling_ge_max hi₁ hi₂ asperationApplies hc)

/-- Damage tier under § 125 ods. 1, from below the smallest statutory
threshold up to damage of a large extent (*škoda veľkého rozsahu*). -/
inductive DamageTier where
  | underSmall
  | mala
  | vacsia
  | znacna
  | velkehoRozsahu
  deriving DecidableEq, Repr

/-- Severity rank of a damage tier, used only to state monotonicity:
`underSmall` (0) up to `velkehoRozsahu` (4). -/
def DamageTier.rank : DamageTier → Nat
  | .underSmall => 0
  | .mala => 1
  | .vacsia => 2
  | .znacna => 3
  | .velkehoRozsahu => 4

/-- Classify damage (in whole euros) under § 125 ods. 1.

§ 125 ods. 1: „Škodou malou sa rozumie škoda prevyšujúca sumu 700 eur.
Škodou väčšou sa rozumie škoda prevyšujúca sumu 20 000 eur. Značnou škodou
sa rozumie škoda prevyšujúca sumu 250 000 eur. Škodou veľkého rozsahu sa
rozumie škoda prevyšujúca sumu 650 000 eur. Tieto hľadiská sa použijú
rovnako na určenie výšky prospechu, hodnoty veci a rozsahu činu.“

Every threshold is strict (*prevyšujúca*), so exactly 700 € is still below
small damage, and small damage starts at 701 €. -/
def classifyDamage (eur : Nat) : DamageTier :=
  if eur ≤ 700 then .underSmall
  else if eur ≤ 20000 then .mala
  else if eur ≤ 250000 then .vacsia
  else if eur ≤ 650000 then .znacna
  else .velkehoRozsahu

theorem classifyDamage_mono {a b : Nat} (h : a ≤ b) :
    (classifyDamage a).rank ≤ (classifyDamage b).rank := by
  simp only [classifyDamage] <;> (try split) <;> (try split) <;> (try split) <;>
    (try split) <;> (try split) <;> (try split) <;> (try split) <;> (try split) <;>
    simp only [DamageTier.rank] <;> omega

theorem classifyDamage_700_underSmall :
    classifyDamage 700 = .underSmall := by decide

theorem classifyDamage_701_mala :
    classifyDamage 701 = .mala := by decide

theorem classifyDamage_20000_mala :
    classifyDamage 20000 = .mala := by decide

theorem classifyDamage_20001_vacsia :
    classifyDamage 20001 = .vacsia := by decide

theorem classifyDamage_250000_vacsia :
    classifyDamage 250000 = .vacsia := by decide

theorem classifyDamage_250001_znacna :
    classifyDamage 250001 = .znacna := by decide

theorem classifyDamage_650000_znacna :
    classifyDamage 650000 = .znacna := by decide

theorem classifyDamage_650001_velkehoRozsahu :
    classifyDamage 650001 = .velkehoRozsahu := by decide

theorem boundary_classify_precin_cliffs :
    classifyOffense .negligent 999 999 = .precin ∧
      classifyOffense .negligent 120 300 = .precin ∧
      classifyOffense .intentional 0 60 = .precin ∧
      classifyOffense .intentional 0 61 = .zlocin := by
  decide

theorem boundary_classify_zlocin_oz_cliffs :
    classifyOffense .intentional 119 300 = .zlocin ∧
      classifyOffense .intentional 120 300 = .obzvlastZavaznyZlocin ∧
      classifyOffense .intentional 120 60 = .precin ∧
      classifyOffense .intentional 120 61 = .obzvlastZavaznyZlocin := by
  decide

theorem boundary_recidivism_floors :
    recidivismAdjustedFloor .precin 24 120 = 24 ∧
      recidivismAdjustedFloor .zlocin 24 120 = 56 ∧
      recidivismAdjustedFloor .obzvlastZavaznyZlocin 24 120 = 72 ∧
      recidivismAdjustedFloor .zlocin 60 180 = 100 ∧
      recidivismAdjustedFloor .obzvlastZavaznyZlocin 60 180 = 120 := by
  decide

theorem boundary_recidivism_degenerate_spans :
    recidivismAdjustedFloor .zlocin 60 60 = 60 ∧
      recidivismAdjustedFloor .obzvlastZavaznyZlocin 60 60 = 60 ∧
      recidivismAdjustedFloor .zlocin 0 2 = 0 ∧
      recidivismAdjustedFloor .obzvlastZavaznyZlocin 0 2 = 1 ∧
      recidivismAdjustedFloor .zlocin 0 3 = 1 ∧
      recidivismAdjustedFloor .precin 5 4 = 5 := by
  decide

theorem boundary_extraordinary_branch_cliffs :
    extraordinaryReductionFloorMonths false 59 = 6 ∧
      extraordinaryReductionFloorMonths false 60 = 24 ∧
      extraordinaryReductionFloorMonths false 119 = 24 ∧
      extraordinaryReductionFloorMonths false 120 = 60 ∧
      extraordinaryReductionFloorMonths false 179 = 60 ∧
      extraordinaryReductionFloorMonths false 180 = 96 ∧
      extraordinaryReductionFloorMonths false 300 = 96 := by
  decide

theorem boundary_extraordinary_extreme_and_low :
    extraordinaryReductionFloorMonths true 0 = 240 ∧
      extraordinaryReductionFloorMonths true 59 = 240 ∧
      extraordinaryReductionFloorMonths true 180 = 240 ∧
      extraordinaryReductionFloorMonths false 12 = 6 ∧
      extraordinaryReductionFloorMonths false 0 = 6 := by
  decide

theorem boundary_aggregate_no_asperation_and_asperation :
    aggregateFloor 24 60 = 60 ∧
      aggregateFloor 60 24 = 60 ∧
      aggregateCeiling 60 120 false = 120 ∧
      aggregateCeiling 60 120 true = 160 ∧
      aggregateCeiling 120 60 true = 160 := by
  decide

theorem boundary_aggregate_asperation_cap :
    aggregateCeiling 240 100 true = 300 ∧
      aggregateCeiling 225 0 true = 300 ∧
      aggregateCeiling 224 0 true = 298 ∧
      aggregateCeiling 300 0 true = 300 ∧
      aggregateCeiling 0 0 true = 0 := by
  decide

end SkLaw.Rules.CriminalCode
