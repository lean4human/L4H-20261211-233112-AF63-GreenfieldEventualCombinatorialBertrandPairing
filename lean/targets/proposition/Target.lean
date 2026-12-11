import Mathlib

def wishpool_target_prop : Prop :=
  ∀ f : Polynomial ℤ,
    (∀ n : ℕ, 0 < n → 0 < f.eval (n : ℤ)) →
      let p : MvPolynomial (Fin 2) ℤ :=
        Polynomial.eval₂ MvPolynomial.C (MvPolynomial.X 0) f +
          Polynomial.eval₂ MvPolynomial.C (MvPolynomial.X 1) f
      let content : ℕ := p.support.gcd fun m => (p.coeff m).natAbs
      (∃ K : ℕ, ∀ k > K, ∃ partner : ℕ → ℕ, ∀ i < 2 * k,
        partner i < 2 * k ∧ partner (partner i) = i ∧ partner i ≠ i ∧
          Nat.Prime ((f.eval ((i + 1 : ℕ) : ℤ) +
            f.eval ((partner i + 1 : ℕ) : ℤ)).toNat)) ↔
        Irreducible p ∧ content = 1
