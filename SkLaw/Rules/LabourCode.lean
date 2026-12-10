/-!
# SkLaw.Rules.LabourCode: notice period and severance pay

Substantive formalisation of *Zákonník práce* (`311/2001 Z. z.`), § 62
(*Výpovedná doba*, notice period) and § 76 (*Odstupné*, severance pay),
based on the official Slov-Lex consolidated text in
`data/raw/2001/311.html`.

Scope: § 62 ods. 2, 3, 4, 6, 8 and § 76 ods. 1, 2, 3, 5. The remaining
paragraphs are procedural or out of scope here: § 62 ods. 1 and 7 (end and
commencement of the notice period), § 62 ods. 5 (counting repeated
fixed-term employment towards the qualifying years), and § 76 ods. 4, 6, 7, 8
(repayment on re-hiring, payment date, voluntary severance, death). The
average monthly earnings (*priemerný mesačný zárobok*) is taken as a given
whole number of cents; computing it is a separate question.

Two modelling choices are worth stating. First, `TerminationReason`
distinguishes the § 62 ods. 3 notice ground (`orgOrHealth63_1_ab`: § 63 ods. 1
písm. a) or b), or long-term loss of capacity for health reasons) from the
§ 76 ods. 1–2 severance ground (`orgOrHealth63_1_abf`, which adds písm. f));
each function below applies its own paragraph's ground and treats the other
variant under the general rule. Second, § 76 ods. 5 (*prechod práv a
povinností*) is modelled as a general bar: with a transfer of undertakings
the severance multiplier is always `0`.

Core Lean only, no Mathlib.
-/

namespace SkLaw.Rules.LabourCode

/-- Party giving notice: the employer (*zamestnávateľ*) or the employee
(*zamestnanec*). See § 62 ods. 3–4 (employer notice) and § 62 ods. 6
(employee notice). -/
inductive TerminationParty where
  | employer
  | employee
  deriving DecidableEq, Repr

/-- Mode of termination: notice (*výpoveď*) or agreement (*dohoda*).
Section 76 ods. 1 attaches severance to notice, ods. 2 to agreement, and
ods. 3 to either. -/
inductive TerminationMode where
  | notice
  | agreement
  deriving DecidableEq, Repr

/-- Ground for termination, grouped by the paragraph attaching a consequence.

- `orgOrHealth63_1_ab`: the § 62 ods. 3 notice ground — § 63 ods. 1 písm. a)
  or b), or the employee has long-term lost capacity for the current work for
  health reasons (*stratil spôsobilosť podľa lekárskeho posudku*).
- `orgOrHealth63_1_abf`: the § 76 ods. 1–2 severance ground — § 63 ods. 1
  písm. a), b) or f), or the same long-term health ground.
- `workInjuryOrDisease`: the § 76 ods. 3 ground — the employee must not
  perform the work because of a work injury, occupational disease or threat
  of one, or has reached the maximum permissible exposure at the workplace.
- `other`: any other ground. -/
inductive TerminationReason where
  | orgOrHealth63_1_ab
  | orgOrHealth63_1_abf
  | workInjuryOrDisease
  | other
  deriving DecidableEq, Repr

/-- Minimum notice period in months (§ 62 *Výpovedná doba*), as a function of
the party giving notice, the ground, and the completed years of employment
with the employer at delivery of the notice.

- § 62 ods. 2: the notice period is at least one month unless the Act
  provides otherwise (the `1` baseline below).
- § 62 ods. 3 (employer notice on `orgOrHealth63_1_ab` grounds): at least two
  months after at least one year and less than five years of employment, and
  at least three months after at least five years.
- § 62 ods. 4 (employer notice on other grounds): at least two months after
  at least one year. Písm. f) is not listed in ods. 3, so the severance
  ground `orgOrHealth63_1_abf` falls under this general employer rule here.
- § 62 ods. 6 (employee notice): at least two months after at least one year,
  whatever the ground. -/
def minNoticeMonths (party : TerminationParty) (reason : TerminationReason)
    (years : Nat) : Nat :=
  match party, reason with
  | .employer, .orgOrHealth63_1_ab =>
      if 5 ≤ years then 3 else if 1 ≤ years then 2 else 1
  | .employer, _ => if 1 ≤ years then 2 else 1
  | .employee, _ => if 1 ≤ years then 2 else 1

/-- Maximum monetary compensation the employer may claim when the employee
does not stay through the notice period, in cents (§ 62 ods. 8).

The employer has the right to compensation of at most the product of the
employee's average monthly earnings and the length of the notice period —
but only if so agreed in the employment contract, and the agreement must be
in writing, otherwise it is invalid. Hence `0` without a written agreement,
and the statutory cap `avgMonthlyWageCents * noticeMonths` with one. -/
def maxNonRetentionCompensation (avgMonthlyWageCents : Nat) (noticeMonths : Nat)
    (writtenAgreement : Bool) : Nat :=
  match writtenAgreement with
  | true => avgMonthlyWageCents * noticeMonths
  | false => 0

/-- Minimum severance pay (*odstupné*) as a multiple of the average monthly
earnings (§ 76), as a function of the mode of termination, the ground, the
completed years of employment, whether the employee's own fault or
intoxication caused a work injury, and whether the employee's rights pass to
another employer.

- § 76 ods. 5: no severance at all where, upon organisational changes or
  rationalisation measures, rights and duties under labour relations pass to
  another employer (*prechod práv a povinností*); this bar is applied first.
- § 76 ods. 3 (`workInjuryOrDisease`, by notice or agreement alike): at
  least ten times the average monthly earnings — unless the work injury was
  caused by the employee's culpable breach of safety rules after proper
  instruction, or the employee caused it under the influence of alcohol,
  narcotics or psychotropic substances and the employer could not prevent
  it; in that case `0`.
- § 76 ods. 1 (`orgOrHealth63_1_abf` by notice): `0` below two years; one
  month's earnings from two to under five years; two from five to under ten;
  three from ten to under twenty; four from twenty years.
- § 76 ods. 2 (`orgOrHealth63_1_abf` by agreement): one month's earnings
  below two years; two from two to under five; three from five to under ten;
  four from ten to under twenty; five from twenty years.
- Every other ground (including the § 62 ods. 3 notice ground `orgOrHealth63_1_ab`
  as such) carries no statutory minimum severance: `0`. -/
def minSeveranceMultiplier (mode : TerminationMode) (reason : TerminationReason)
    (years : Nat) (employeeFaultOrIntoxicated : Bool)
    (transferOfUndertaking : Bool) : Nat :=
  match transferOfUndertaking with
  | true => 0
  | false =>
    match reason with
    | .workInjuryOrDisease =>
      match employeeFaultOrIntoxicated with
      | true => 0
      | false => 10
    | .orgOrHealth63_1_abf =>
      match mode with
      | .notice =>
        if 20 ≤ years then 4
        else if 10 ≤ years then 3
        else if 5 ≤ years then 2
        else if 2 ≤ years then 1
        else 0
      | .agreement =>
        if 20 ≤ years then 5
        else if 10 ≤ years then 4
        else if 5 ≤ years then 3
        else if 2 ≤ years then 2
        else 1
    | _ => 0

/-- Minimum severance pay in cents: the § 76 multiplier times the average
monthly earnings (*priemerný mesačný zárobok*). -/
def minSeveranceCents (mode : TerminationMode) (reason : TerminationReason)
    (years : Nat) (employeeFaultOrIntoxicated : Bool)
    (transferOfUndertaking : Bool) (avgMonthlyWageCents : Nat) : Nat :=
  minSeveranceMultiplier mode reason years employeeFaultOrIntoxicated
    transferOfUndertaking * avgMonthlyWageCents

/-- The one-month floor of § 62 ods. 2 is universal: every minimum notice
period is at least one month, whatever the party, ground or seniority. -/
theorem minNoticeMonths_ge_one (party : TerminationParty)
    (reason : TerminationReason) (years : Nat) :
    1 ≤ minNoticeMonths party reason years := by
  cases party <;> cases reason <;> simp only [minNoticeMonths] <;>
    (try split) <;> (try split) <;> (try split) <;> omega

/-- Three months (§ 62 ods. 3 písm. b)) is the statutory ceiling: no minimum
notice period exceeds three months. -/
theorem minNoticeMonths_le_three (party : TerminationParty)
    (reason : TerminationReason) (years : Nat) :
    minNoticeMonths party reason years ≤ 3 := by
  cases party <;> cases reason <;> simp only [minNoticeMonths] <;>
    (try split) <;> (try split) <;> (try split) <;> omega

/-- Minimum notice never shrinks with longer service: it is monotone
non-decreasing in the completed years of employment, for every party and
ground. -/
theorem minNoticeMonths_mono (party : TerminationParty)
    (reason : TerminationReason) {y1 y2 : Nat} (h : y1 ≤ y2) :
    minNoticeMonths party reason y1 ≤ minNoticeMonths party reason y2 := by
  cases party <;> cases reason <;> simp only [minNoticeMonths] <;>
    (try split) <;> (try split) <;> (try split) <;> (try split) <;> (try split) <;>
    (try split) <;> omega

/-- § 62 ods. 3 against § 62 ods. 4: employer notice on the organisational or
health ground (`orgOrHealth63_1_ab`) is never shorter than employer notice on
other grounds, at any seniority. The gap is strict exactly from five years
(three months against two). -/
theorem employer_org_notice_ge_other (years : Nat) :
    minNoticeMonths .employer .other years ≤
      minNoticeMonths .employer .orgOrHealth63_1_ab years := by
  simp only [minNoticeMonths] <;>
    (try split) <;> (try split) <;> (try split) <;> omega

/-- § 62 ods. 4 and § 62 ods. 6 coincide numerically: employer notice on
other grounds and employee notice (on any ground) both give the same
minimum — two months from one year of employment, one month below it. -/
theorem employer_other_eq_employee_notice (reason : TerminationReason)
    (years : Nat) :
    minNoticeMonths .employer .other years =
      minNoticeMonths .employee reason years := by
  cases reason <;> simp only [minNoticeMonths] <;>
    (try split) <;> (try split) <;> omega

/-- The severance ground `orgOrHealth63_1_abf` is not a § 62 ods. 3 ground
(písm. f) is absent there), so employer notice on it follows the general
§ 62 ods. 4 rule and equals employer notice on other grounds. -/
theorem employer_abf_eq_other_notice (years : Nat) :
    minNoticeMonths .employer .orgOrHealth63_1_abf years =
      minNoticeMonths .employer .other years := by
  simp only [minNoticeMonths] <;> (try split) <;> (try split) <;> omega

/-- Employee notice (§ 62 ods. 6) never exceeds employer notice on the
§ 62 ods. 3 ground, at any seniority and on any employee ground. -/
theorem minNoticeMonths_employee_le_employer_org (reason : TerminationReason)
    (years : Nat) :
    minNoticeMonths .employee reason years ≤
      minNoticeMonths .employer .orgOrHealth63_1_ab years := by
  cases reason <;> simp only [minNoticeMonths] <;>
    (try split) <;> (try split) <;> (try split) <;> (try split) <;>
    (try split) <;> omega

/-- § 62 ods. 3 písm. b): from five years of employment, employer notice on
the organisational or health ground is exactly three months at minimum. -/
theorem minNoticeMonths_employer_org_eq_three_of_ge_five (years : Nat)
    (h : 5 ≤ years) :
    minNoticeMonths .employer .orgOrHealth63_1_ab years = 3 := by
  simp [minNoticeMonths, h]

/-- § 62 ods. 3 písm. a): from one year to under five years of employment,
employer notice on the organisational or health ground is exactly two months
at minimum. -/
theorem minNoticeMonths_employer_org_eq_two_of (years : Nat)
    (h1 : 1 ≤ years) (h5 : years < 5) :
    minNoticeMonths .employer .orgOrHealth63_1_ab years = 2 := by
  simp [minNoticeMonths, h1, show ¬ (5 ≤ years) by omega]

/-- § 62 ods. 6: employee notice is exactly two months at minimum from one
year of employment, on every ground. -/
theorem minNoticeMonths_employee_eq_two_of_ge_one (reason : TerminationReason)
    (years : Nat) (h : 1 ≤ years) :
    minNoticeMonths .employee reason years = 2 := by
  cases reason <;> simp [minNoticeMonths, h]

/-- Below one year of employment no rule in § 62 ods. 3, 4 or 6 lengthens the
period, so the § 62 ods. 2 baseline of one month is the minimum for every
party and ground. -/
theorem minNoticeMonths_eq_one_of_years_zero (party : TerminationParty)
    (reason : TerminationReason) :
    minNoticeMonths party reason 0 = 1 := by
  cases party <;> cases reason <;> decide

/-- § 76 ods. 5: where rights and duties pass to another employer
(*prechod práv a povinností z pracovnoprávnych vzťahov*), no severance is due
at all — for every mode, ground, seniority and fault constellation. -/
theorem severance_transfer_zero (mode : TerminationMode)
    (reason : TerminationReason) (years : Nat)
    (employeeFaultOrIntoxicated : Bool) :
    minSeveranceMultiplier mode reason years employeeFaultOrIntoxicated true = 0 := by
  cases mode <;> cases reason <;> cases employeeFaultOrIntoxicated <;>
    simp [minSeveranceMultiplier]

/-- Minimum severance never shrinks with longer service: the § 76 multiplier
is monotone non-decreasing in completed years, for every mode, ground, fault
and transfer constellation. -/
theorem severance_mono (mode : TerminationMode) (reason : TerminationReason)
    (employeeFaultOrIntoxicated transferOfUndertaking : Bool)
    {y1 y2 : Nat} (h : y1 ≤ y2) :
    minSeveranceMultiplier mode reason y1 employeeFaultOrIntoxicated
        transferOfUndertaking ≤
      minSeveranceMultiplier mode reason y2 employeeFaultOrIntoxicated
        transferOfUndertaking := by
  cases mode <;> cases reason <;> cases employeeFaultOrIntoxicated <;>
    cases transferOfUndertaking <;> simp only [minSeveranceMultiplier] <;>
    (try split) <;> (try split) <;> (try split) <;> (try split) <;>
    (try split) <;> (try split) <;> (try split) <;> (try split) <;> omega

/-- § 76 ods. 1 against § 76 ods. 2: on the organisational or health ground
(`orgOrHealth63_1_abf`), termination by agreement always carries exactly one
more monthly wage of minimum severance than termination by notice — at every
seniority, with or without employee fault (fault only matters under ods. 3),
and absent a transfer of undertakings. The step tables of ods. 1 and ods. 2
differ by exactly this one month in every band, including below two years
(`0` against `1`). -/
theorem severance_agreement_strictly_dominates_notice (years : Nat)
    (employeeFaultOrIntoxicated : Bool) :
    minSeveranceMultiplier .agreement .orgOrHealth63_1_abf years
        employeeFaultOrIntoxicated false =
      minSeveranceMultiplier .notice .orgOrHealth63_1_abf years
        employeeFaultOrIntoxicated false + 1 := by
  cases employeeFaultOrIntoxicated <;> simp only [minSeveranceMultiplier] <;>
    (try split) <;> (try split) <;> (try split) <;> (try split) <;>
    (try split) <;> (try split) <;> (try split) <;> (try split) <;> omega

/-- § 76 ods. 3 dominates the rest of § 76: where the employee bears no fault
and no transfer is involved, the work-injury multiplier `10` is at least every
other statutory multiplier (the largest organisational/health amount is `5`,
§ 76 ods. 2 písm. e)), for every mode, ground and seniority. -/
theorem severance_workInjury_dominates_all (mode : TerminationMode)
    (reason : TerminationReason) (years : Nat)
    (employeeFaultOrIntoxicated : Bool) :
    minSeveranceMultiplier mode .workInjuryOrDisease years false false ≥
      minSeveranceMultiplier mode reason years employeeFaultOrIntoxicated false := by
  cases mode <;> cases reason <;> cases employeeFaultOrIntoxicated <;>
    simp only [minSeveranceMultiplier] <;>
    (try split) <;> (try split) <;> (try split) <;> (try split) <;>
    (try split) <;> (try split) <;> (try split) <;> (try split) <;> omega

/-- § 76 ods. 3, second sentence: the ten-month severance is lost where the
work injury was caused by the employee's culpable breach of safety
regulations after proper instruction, or by the employee under the influence
of alcohol, narcotics or psychotropics where the employer could not prevent
it. Fault therefore zeroes the multiplier in both modes and with or without
a transfer. -/
theorem severance_workInjury_fault_zero (mode : TerminationMode) (years : Nat)
    (transferOfUndertaking : Bool) :
    minSeveranceMultiplier mode .workInjuryOrDisease years true
      transferOfUndertaking = 0 := by
  cases mode <;> cases transferOfUndertaking <;> simp [minSeveranceMultiplier]

/-- § 76 ods. 3, first sentence: absent employee fault or intoxication (and
absent a transfer), the work-injury severance is exactly ten monthly wages,
by notice and by agreement alike, at every seniority. -/
theorem severance_workInjury_eq_ten_of_no_fault (mode : TerminationMode)
    (years : Nat) :
    minSeveranceMultiplier mode .workInjuryOrDisease years false false = 10 := by
  cases mode <;> simp [minSeveranceMultiplier]

/-- § 76 ods. 1–3 are exhaustive for the statutory minimum: on any other
ground the minimum severance multiplier is `0` (any voluntary severance
under § 76 ods. 7 is outside this minimum). -/
theorem severance_other_zero (mode : TerminationMode) (years : Nat)
    (employeeFaultOrIntoxicated transferOfUndertaking : Bool) :
    minSeveranceMultiplier mode .other years employeeFaultOrIntoxicated
      transferOfUndertaking = 0 := by
  cases mode <;> cases employeeFaultOrIntoxicated <;>
    cases transferOfUndertaking <;> simp [minSeveranceMultiplier]

/-- The § 62 ods. 3 notice ground as such (`orgOrHealth63_1_ab`) is not one of
the § 76 ods. 1–2 severance grounds in this model, so it carries no statutory
minimum severance (see the modelling note in the module header). -/
theorem severance_orgAb_zero (mode : TerminationMode) (years : Nat)
    (employeeFaultOrIntoxicated transferOfUndertaking : Bool) :
    minSeveranceMultiplier mode .orgOrHealth63_1_ab years
      employeeFaultOrIntoxicated transferOfUndertaking = 0 := by
  cases mode <;> cases employeeFaultOrIntoxicated <;>
    cases transferOfUndertaking <;> simp [minSeveranceMultiplier]

/-- Ten monthly wages (§ 76 ods. 3) ceiling the whole of § 76: no minimum
severance multiplier exceeds `10`, whatever the mode, ground, seniority,
fault or transfer constellation. -/
theorem severance_le_ten (mode : TerminationMode) (reason : TerminationReason)
    (years : Nat) (employeeFaultOrIntoxicated transferOfUndertaking : Bool) :
    minSeveranceMultiplier mode reason years employeeFaultOrIntoxicated
      transferOfUndertaking ≤ 10 := by
  cases mode <;> cases reason <;> cases employeeFaultOrIntoxicated <;>
    cases transferOfUndertaking <;> simp only [minSeveranceMultiplier] <;>
    (try split) <;> (try split) <;> (try split) <;> (try split) <;> omega

/-- Agreement never pays less severance than notice (§ 76 ods. 1 against
ods. 2): for every ground, seniority, fault and transfer constellation the
notice multiplier is at most the agreement multiplier. On the
`orgOrHealth63_1_abf` ground the inequality is always strict by exactly one
(`severance_agreement_strictly_dominates_notice`); elsewhere the two coincide. -/
theorem severance_agreement_ge_notice_all (reason : TerminationReason)
    (years : Nat) (employeeFaultOrIntoxicated transferOfUndertaking : Bool) :
    minSeveranceMultiplier .notice reason years employeeFaultOrIntoxicated
        transferOfUndertaking ≤
      minSeveranceMultiplier .agreement reason years employeeFaultOrIntoxicated
        transferOfUndertaking := by
  cases reason <;> cases employeeFaultOrIntoxicated <;>
    cases transferOfUndertaking <;> simp only [minSeveranceMultiplier] <;>
    (try split) <;> (try split) <;> (try split) <;> (try split) <;>
    (try split) <;> (try split) <;> (try split) <;> (try split) <;> omega

/-- The combined notice-plus-severance trade-off (§ 62 ods. 3 with § 76
ods. 1–2), in months of earnings: employer notice on the § 62 ods. 3 ground
pays the notice period plus the ods. 1 severance, while agreement pays only
the ods. 2 severance. Since ods. 2 severance exceeds ods. 1 severance by
exactly one month (`severance_agreement_strictly_dominates_notice`), the
notice route exceeds the agreement route by exactly `notice - 1` months:
the notice period's length beyond the first month is the whole of the
notice route's advantage, and the agreement premium claws back one month
of it. -/
theorem severance_total_notice_plus_severance_tradeoff (years : Nat) :
    minNoticeMonths .employer .orgOrHealth63_1_ab years +
        minSeveranceMultiplier .notice .orgOrHealth63_1_abf years false false =
      minSeveranceMultiplier .agreement .orgOrHealth63_1_abf years false false +
        (minNoticeMonths .employer .orgOrHealth63_1_ab years - 1) := by
  have h1 := severance_agreement_strictly_dominates_notice years false
  have h2 := minNoticeMonths_ge_one .employer .orgOrHealth63_1_ab years
  omega

/-- Trade-off cliff at one year: below one year of employment the notice
period is a single month (§ 62 ods. 2), the ods. 1 severance is `0`
(§ 76 ods. 1), and the ods. 2 agreement severance is one month (§ 76 ods. 2
písm. a)); the two routes pay exactly the same total. -/
theorem severance_tradeoff_eq_at_zero_years :
    minNoticeMonths .employer .orgOrHealth63_1_ab 0 +
        minSeveranceMultiplier .notice .orgOrHealth63_1_abf 0 false false =
      minSeveranceMultiplier .agreement .orgOrHealth63_1_abf 0 false false := by
  decide

/-- Trade-off in the 1-to-under-5-years band (§ 62 ods. 3 písm. a)): the
notice route (two months' notice plus ods. 1 severance) exceeds the
agreement route (ods. 2 severance) by exactly one month. -/
theorem severance_tradeoff_succ_at_one_to_four_years (years : Nat)
    (h1 : 1 ≤ years) (h5 : years < 5) :
    minNoticeMonths .employer .orgOrHealth63_1_ab years +
        minSeveranceMultiplier .notice .orgOrHealth63_1_abf years false false =
      minSeveranceMultiplier .agreement .orgOrHealth63_1_abf years false false + 1 := by
  have ht := severance_total_notice_plus_severance_tradeoff years
  have hn := minNoticeMonths_employer_org_eq_two_of years h1 h5
  omega

/-- Trade-off from five years (§ 62 ods. 3 písm. b)): the notice route (three
months' notice plus ods. 1 severance) exceeds the agreement route (ods. 2
severance) by exactly two months, at every longer seniority. -/
theorem severance_tradeoff_add_two_at_ge_five_years (years : Nat)
    (h : 5 ≤ years) :
    minNoticeMonths .employer .orgOrHealth63_1_ab years +
        minSeveranceMultiplier .notice .orgOrHealth63_1_abf years false false =
      minSeveranceMultiplier .agreement .orgOrHealth63_1_abf years false false + 2 := by
  have ht := severance_total_notice_plus_severance_tradeoff years
  have hn := minNoticeMonths_employer_org_eq_three_of_ge_five years h
  omega

/-- Severance in cents is definitionally the § 76 multiplier times the
average monthly earnings. -/
theorem minSeveranceCents_eq_multiplier_mul (mode : TerminationMode)
    (reason : TerminationReason) (years : Nat)
    (employeeFaultOrIntoxicated transferOfUndertaking : Bool)
    (avgMonthlyWageCents : Nat) :
    minSeveranceCents mode reason years employeeFaultOrIntoxicated
        transferOfUndertaking avgMonthlyWageCents =
      minSeveranceMultiplier mode reason years employeeFaultOrIntoxicated
        transferOfUndertaking * avgMonthlyWageCents :=
  rfl

/-- § 76 ods. 5 in cents: with a transfer of undertakings, the minimum
severance is zero cents at any wage. -/
theorem minSeveranceCents_transfer_zero (mode : TerminationMode)
    (reason : TerminationReason) (years : Nat)
    (employeeFaultOrIntoxicated : Bool) (avgMonthlyWageCents : Nat) :
    minSeveranceCents mode reason years employeeFaultOrIntoxicated true
      avgMonthlyWageCents = 0 := by
  unfold minSeveranceCents
  rw [severance_transfer_zero]
  simp

/-- § 76 ods. 1 against ods. 2 in cents: on the organisational/health ground,
agreement severance exceeds notice severance by exactly one average monthly
wage, at every seniority and wage level. -/
theorem minSeveranceCents_agreement_eq_notice_add_wage (years : Nat)
    (employeeFaultOrIntoxicated : Bool) (avgMonthlyWageCents : Nat) :
    minSeveranceCents .agreement .orgOrHealth63_1_abf years
        employeeFaultOrIntoxicated false avgMonthlyWageCents =
      minSeveranceCents .notice .orgOrHealth63_1_abf years
        employeeFaultOrIntoxicated false avgMonthlyWageCents +
        avgMonthlyWageCents := by
  unfold minSeveranceCents
  rw [severance_agreement_strictly_dominates_notice, Nat.add_mul, Nat.one_mul]

/-- Minimum severance in cents is monotone in the average monthly wage: a
higher wage cannot lower the § 76 amount. -/
theorem minSeveranceCents_mono_wage (mode : TerminationMode)
    (reason : TerminationReason) (years : Nat)
    (employeeFaultOrIntoxicated transferOfUndertaking : Bool)
    {w1 w2 : Nat} (h : w1 ≤ w2) :
    minSeveranceCents mode reason years employeeFaultOrIntoxicated
        transferOfUndertaking w1 ≤
      minSeveranceCents mode reason years employeeFaultOrIntoxicated
        transferOfUndertaking w2 := by
  unfold minSeveranceCents
  exact Nat.mul_le_mul (Nat.le_refl _) h

/-- § 62 ods. 8: without a written agreement on the compensation, the
agreement is invalid and the employer's claim is zero cents, at any wage and
notice length. -/
theorem maxNonRetentionCompensation_of_no_written_agreement
    (avgMonthlyWageCents noticeMonths : Nat) :
    maxNonRetentionCompensation avgMonthlyWageCents noticeMonths false = 0 := by
  simp [maxNonRetentionCompensation]

/-- § 62 ods. 8: with a written agreement, the statutory cap is exactly the
product of the average monthly earnings and the notice-period length. -/
theorem maxNonRetentionCompensation_of_written_agreement
    (avgMonthlyWageCents noticeMonths : Nat) :
    maxNonRetentionCompensation avgMonthlyWageCents noticeMonths true =
      avgMonthlyWageCents * noticeMonths := by
  simp [maxNonRetentionCompensation]

/-- § 62 ods. 8 cap: the compensation never exceeds the product of average
monthly earnings and notice length, with or without a written agreement. -/
theorem maxNonRetentionCompensation_le_product (avgMonthlyWageCents noticeMonths : Nat)
    (writtenAgreement : Bool) :
    maxNonRetentionCompensation avgMonthlyWageCents noticeMonths writtenAgreement ≤
      avgMonthlyWageCents * noticeMonths := by
  cases writtenAgreement <;> simp only [maxNonRetentionCompensation] <;> omega

/-- § 62 ods. 8: the compensation cap grows with the notice period — a longer
notice period cannot lower the maximum claim. -/
theorem maxNonRetentionCompensation_mono_months (avgMonthlyWageCents : Nat)
    {m1 m2 : Nat} (h : m1 ≤ m2) (writtenAgreement : Bool) :
    maxNonRetentionCompensation avgMonthlyWageCents m1 writtenAgreement ≤
      maxNonRetentionCompensation avgMonthlyWageCents m2 writtenAgreement := by
  cases writtenAgreement with
  | false => simp only [maxNonRetentionCompensation]; omega
  | true =>
    simp only [maxNonRetentionCompensation]
    exact Nat.mul_le_mul (Nat.le_refl _) h

/-! ## Boundary values

Concrete evaluations at every statutory threshold year (section 62 thresholds
at 1 and 5 years; section 76 thresholds at 2, 5, 10 and 20 years), plus the
§ 76 ods. 3 fault bar, the § 76 ods. 5 transfer bar, and cent amounts. -/

theorem boundary_years_0 :
    minNoticeMonths .employer .orgOrHealth63_1_ab 0 = 1 ∧
      minSeveranceMultiplier .notice .orgOrHealth63_1_abf 0 false false = 0 ∧
      minSeveranceMultiplier .agreement .orgOrHealth63_1_abf 0 false false = 1 := by
  decide

theorem boundary_years_1 :
    minNoticeMonths .employer .orgOrHealth63_1_ab 1 = 2 ∧
      minSeveranceMultiplier .notice .orgOrHealth63_1_abf 1 false false = 0 ∧
      minSeveranceMultiplier .agreement .orgOrHealth63_1_abf 1 false false = 1 := by
  decide

theorem boundary_years_2 :
    minNoticeMonths .employer .orgOrHealth63_1_ab 2 = 2 ∧
      minSeveranceMultiplier .notice .orgOrHealth63_1_abf 2 false false = 1 ∧
      minSeveranceMultiplier .agreement .orgOrHealth63_1_abf 2 false false = 2 := by
  decide

theorem boundary_years_4 :
    minNoticeMonths .employer .orgOrHealth63_1_ab 4 = 2 ∧
      minSeveranceMultiplier .notice .orgOrHealth63_1_abf 4 false false = 1 ∧
      minSeveranceMultiplier .agreement .orgOrHealth63_1_abf 4 false false = 2 := by
  decide

theorem boundary_years_5 :
    minNoticeMonths .employer .orgOrHealth63_1_ab 5 = 3 ∧
      minSeveranceMultiplier .notice .orgOrHealth63_1_abf 5 false false = 2 ∧
      minSeveranceMultiplier .agreement .orgOrHealth63_1_abf 5 false false = 3 := by
  decide

theorem boundary_years_9 :
    minNoticeMonths .employer .orgOrHealth63_1_ab 9 = 3 ∧
      minSeveranceMultiplier .notice .orgOrHealth63_1_abf 9 false false = 2 ∧
      minSeveranceMultiplier .agreement .orgOrHealth63_1_abf 9 false false = 3 := by
  decide

theorem boundary_years_10 :
    minNoticeMonths .employer .orgOrHealth63_1_ab 10 = 3 ∧
      minSeveranceMultiplier .notice .orgOrHealth63_1_abf 10 false false = 3 ∧
      minSeveranceMultiplier .agreement .orgOrHealth63_1_abf 10 false false = 4 := by
  decide

theorem boundary_years_19 :
    minNoticeMonths .employer .orgOrHealth63_1_ab 19 = 3 ∧
      minSeveranceMultiplier .notice .orgOrHealth63_1_abf 19 false false = 3 ∧
      minSeveranceMultiplier .agreement .orgOrHealth63_1_abf 19 false false = 4 := by
  decide

theorem boundary_years_20 :
    minNoticeMonths .employer .orgOrHealth63_1_ab 20 = 3 ∧
      minSeveranceMultiplier .notice .orgOrHealth63_1_abf 20 false false = 4 ∧
      minSeveranceMultiplier .agreement .orgOrHealth63_1_abf 20 false false = 5 := by
  decide

theorem boundary_work_injury_and_transfer :
    minSeveranceMultiplier .notice .workInjuryOrDisease 3 false false = 10 ∧
      minSeveranceMultiplier .agreement .workInjuryOrDisease 3 true false = 0 ∧
      minSeveranceMultiplier .agreement .orgOrHealth63_1_abf 20 false true = 0 ∧
      minNoticeMonths .employee .other 0 = 1 ∧
      minNoticeMonths .employee .other 1 = 2 ∧
      minNoticeMonths .employer .other 4 = 2 ∧
      minNoticeMonths .employer .other 5 = 2 := by
  decide

theorem boundary_cents_examples :
    minSeveranceCents .agreement .orgOrHealth63_1_abf 5 false false 250000 = 750000 ∧
      minSeveranceCents .notice .orgOrHealth63_1_abf 20 false false 250000 = 1000000 ∧
      minSeveranceCents .notice .workInjuryOrDisease 1 false false 250000 = 2500000 ∧
      maxNonRetentionCompensation 250000 3 true = 750000 ∧
      maxNonRetentionCompensation 250000 3 false = 0 := by
  decide

end SkLaw.Rules.LabourCode
