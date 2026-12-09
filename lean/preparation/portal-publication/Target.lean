import Mathlib.Combinatorics.SimpleGraph.Hamiltonian
import Mathlib.InformationTheory.Hamming

/-- Add an offset to a labelled position modulo the word length. -/
def mersenneCyclicPosition {n : ℕ} (i : Fin n) (offset : ℕ) : Fin n :=
  letI : NeZero n := ⟨Nat.ne_of_gt (Nat.zero_lt_of_lt i.isLt)⟩
  Fin.ofNat n (i.val + offset)

/-- The empty word is a vertex at length zero. At positive lengths a word
contains a zero, and each maximal cyclic run of ones of length `r` is followed
by at least `r + 1` zeros. The positions retain their labels. -/
def mersennePathAdmissible {n : ℕ} (w : Fin n → Bool) : Prop :=
  (n = 0 ∨ ∃ i, w i = false) ∧
    ∀ i (r : Fin n), 0 < r.val →
      w (mersenneCyclicPosition i (n - 1)) = false →
      (∀ j : Fin n, j.val < r.val → w (mersenneCyclicPosition i j.val) = true) →
      w (mersenneCyclicPosition i r.val) = false →
      ∀ j : Fin n, j.val ≤ r.val →
        w (mersenneCyclicPosition i (r.val + j.val)) = false

def mersennePathGraph (n : ℕ) : SimpleGraph {w : Fin n → Bool // mersennePathAdmissible w} where
  Adj u v := hammingDist u.val v.val = 1
  symm := by
    constructor
    intro u v h
    simpa only [hammingDist_comm v.val u.val] using h
  loopless := by
    constructor
    intro v h
    simp only [hammingDist_self] at h
    omega

def mersenneHasHamiltonianPath (n : ℕ) : Prop :=
  ∃ u v, ∃ p : (mersennePathGraph n).Walk u v, p.IsHamiltonian

/-- Proposed classification for the Hamiltonian-path part of Question 6.1. -/
def wishpool_target_prop : Prop :=
  ∀ n : ℕ, mersenneHasHamiltonianPath n ↔ n % 12 ∈ ({0, 1, 2, 5, 10} : Finset ℕ)
