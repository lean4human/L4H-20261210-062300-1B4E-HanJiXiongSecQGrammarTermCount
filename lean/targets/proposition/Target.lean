import Mathlib

open Polynomial

private abbrev SecLetter := Bool × ℕ

-- The Boolean is false for x and true for y.
private def secDioLe (a b : SecLetter) : Prop :=
  b.2 < a.2 ∨ (a.2 = b.2 ∧ (a.1 = false ∨ b.1 = true))

private instance : DecidableRel secDioLe := fun a b => by
  unfold secDioLe
  infer_instance

private def secDio (w : List SecLetter) : List SecLetter :=
  w.insertionSort secDioLe

private def secShift (w : List SecLetter) : List SecLetter :=
  w.map fun v => (v.1, v.2 + 1)

private noncomputable def secRule (v : SecLetter) : List SecLetter →₀ ℤ[X] :=
  if v.1 then Finsupp.single [v, (false, v.2 + 1)] (X ^ v.2)
  else Finsupp.single [] (X ^ v.2) + Finsupp.single [v, (false, v.2 + 1)] (X ^ v.2)

private noncomputable def secDerivWord (w : List SecLetter) : List SecLetter →₀ ℤ[X] :=
  ∑ j ∈ Finset.range w.length,
    (secRule (w.getD j (false, 0))).sum fun t c =>
      Finsupp.single (secDio (w.take j ++ t ++ secShift (w.drop (j + 1)))) c

private noncomputable def secDeriv (E : List SecLetter →₀ ℤ[X]) : List SecLetter →₀ ℤ[X] :=
  E.sum fun w c => c • secDerivWord w

private def secOmegaFormula (n : ℕ) : ℕ :=
  if n = 1 then 1
  else if n = 2 then 3
  else if n % 2 = 1 then (20 * (n / 2) ^ 3 + 33 * (n / 2) ^ 2 + n / 2 - 6) / 6
  else (20 * (n / 2) - 17) * (n / 2 + 1) * (n / 2) / 6

/-- Han, Ji and Xiong, arXiv:2604.23959v2, Appendix III, Conjecture III.7. -/
def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 1 ≤ n →
    (secDeriv^[n] (Finsupp.single [(true, 0)] 1)).support.card = secOmegaFormula n
