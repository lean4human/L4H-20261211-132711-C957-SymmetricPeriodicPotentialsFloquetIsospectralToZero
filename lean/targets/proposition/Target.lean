import Mathlib

def wishpool_target_prop : Prop :=
  ∀ q : ℕ, 3 < q →
    let floquetMatrix (V : Fin q → ℂ) : Matrix (Fin q) (Fin q) ℂ :=
      fun i j =>
        if i = j then V i
        else if (i.val + 1) % q = j.val ∨ (j.val + 1) % q = i.val then 1
        else 0
    let floquetPolynomial (V : Fin q → ℂ) : Polynomial ℂ :=
      ((floquetMatrix V).map (Polynomial.C (R := ℂ)) -
        (Polynomial.X : Polynomial ℂ) • (1 : Matrix (Fin q) (Fin q) (Polynomial ℂ))).det
    ∃ V : Fin q → ℂ,
      (∃ i : Fin q, V i ≠ 0) ∧
      (∀ i j : Fin q, i.val + j.val + 1 = q → V i = V j) ∧
      floquetPolynomial V = floquetPolynomial (fun _ => 0)
