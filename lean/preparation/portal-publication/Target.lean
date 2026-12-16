import Mathlib

/-- Erdős Problem 1159, stated in the affirmative for finite projective planes. -/
def wishpool_target_prop : Prop :=
  ∃ C : ℕ, 1 < C ∧
    ∀ (P L : Type) [Membership P L] [Fintype P] [Fintype L]
      [Configuration.ProjectivePlane P L],
      ∃ S : Set P, ∀ l : L,
        1 ≤ (S ∩ {p : P | p ∈ l}).ncard ∧
        (S ∩ {p : P | p ∈ l}).ncard ≤ C
