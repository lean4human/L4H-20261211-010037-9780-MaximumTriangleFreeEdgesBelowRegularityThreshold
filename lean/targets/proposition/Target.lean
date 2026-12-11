import Mathlib

def wishpool_target_prop : Prop :=
  let degree := fun (n : ℕ) (G : SimpleGraph (Fin n)) (v : Fin n) =>
    Nat.card (G.neighborSet v)
  let matchingNumber := fun (n : ℕ) (G : SimpleGraph (Fin n)) =>
    sSup {k : ℕ | ∃ M : Finset (Sym2 (Fin n)),
      M.card = k ∧
      (∀ e ∈ M, e ∈ G.edgeSet) ∧
      (M : Set (Sym2 (Fin n))).Pairwise (fun e f => Disjoint e.toFinset f.toFinset)}
  let factorCritical := fun (n : ℕ) (G : SimpleGraph (Fin n)) =>
    0 < n ∧
      ∀ v : Fin n, ∃ M : (G.induce ({v}ᶜ : Set (Fin n))).Subgraph, M.IsPerfectMatching
  let z := fun d : ℕ =>
    sInf {k : ℕ | ∃ (n : ℕ) (G : SimpleGraph (Fin n)),
      G.CliqueFree 3 ∧ factorCritical n G ∧ matchingNumber n G = k ∧
        ((Even d ∧ (∀ v : Fin n, degree n G v = d)) ∨
          (Odd d ∧ (∃ w : Fin n, degree n G w = d - 1 ∧
            ∀ v : Fin n, v ≠ w → degree n G v = d)))}
  let edgeCounts := fun (d i : ℕ) =>
    {k : ℕ | ∃ (n : ℕ) (G : SimpleGraph (Fin n)),
      G.CliqueFree 3 ∧ (∀ v : Fin n, degree n G v ≤ d) ∧
        matchingNumber n G ≤ i ∧ Nat.card G.edgeSet = k}
  ∀ d i : ℕ, 7 ≤ d → d < i → i < z d →
    IsGreatest (edgeCounts d i) (d * i + (i - d) + 1)
