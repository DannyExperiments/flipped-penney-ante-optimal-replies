import Std

namespace FlippedPenney

/-- A border one shorter than the whole nonempty word forces every
letter to coincide with its first letter. The alphabet is arbitrary. -/
theorem almost_full_border {α : Type} (a : α) (xs : List α)
    (border : (a :: xs).dropLast = xs) : ∀ x ∈ xs, x = a := by
  induction xs generalizing a with
  | nil => simp
  | cons b bs ih =>
    change a :: (b :: bs).dropLast = b :: bs at border
    have h := List.cons.inj border
    rcases h with ⟨rfl, tail⟩
    intro x mem
    rcases List.mem_cons.mp mem with rfl | mem
    · rfl
    · exact ih _ tail x mem

/-- Strict comparison after clearing positive denominators. The second
hypothesis for e=0 is supplied by the nonconstant word's missing border. -/
theorem strict_odds (N X b e : Int) (order : N ≤ X) (pos : 0 < N)
    (cross : 0 ≤ e) (budget : b + 2*e ≤ N-2)
    (zeroCase : e = 0 → b < N-2) :
    X*(N+b) < (2*N-2)*(X-e) := by
  by_cases h : e = 0
  · have hb := zeroCase h
    subst e
    have hm := Int.mul_pos (show 0 < X by omega) (show 0 < N-2-b by omega)
    grind
  · have h₁ := Int.mul_nonneg (show 0 ≤ X by omega) (show 0 ≤ N-2-b-2*e by omega)
    have h₂ := Int.mul_nonneg (show 0 ≤ X-N by omega) (show 0 ≤ 2*e by omega)
    grind
#print axioms almost_full_border
#print axioms strict_odds
end FlippedPenney
