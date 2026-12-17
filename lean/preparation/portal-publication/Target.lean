import Mathlib

def wishpool_target_prop : Prop :=
  let primorial : ℕ → ℕ := fun k =>
    (Finset.range k).prod (Nat.nth Nat.Prime)
  let gapValues : ℕ → Finset ℕ := fun k =>
    let n := primorial k
    let residues := ((Finset.range n).filter (fun a => 0 < a ∧ Nat.Coprime a n)).sort (· ≤ ·)
    (List.zipWith (fun a b => b - a) residues residues.tail).toFinset
  ∃ K : ℕ, 2 ≤ K ∧
    ∀ k : ℕ, K ≤ k →
      let gaps := gapValues k
      let maxGap : ℕ := gaps.sup id
      ∀ t : ℕ, 0 < t → Even t → t ≤ maxGap → t ∈ gaps
