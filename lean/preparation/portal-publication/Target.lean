import Mathlib

structure LinIntervalColoring (n span : ℕ) where
  edges : Finset (Fin n × Fin n)
  color : Fin n × Fin n → ℕ
  ordered : ∀ e ∈ edges, e.1 < e.2
  palette : ∀ e ∈ edges, 1 ≤ color e ∧ color e ≤ span
  proper : ∀ e ∈ edges, ∀ f ∈ edges, ∀ v ∈ ({e.1, e.2} : Finset (Fin n)),
    v ∈ ({f.1, f.2} : Finset (Fin n)) → color e = color f → e = f
  covers : ∀ t : ℕ, 1 ≤ t → t ≤ span → ∃ e ∈ edges, color e = t
  first : Fin n → ℕ
  stop : Fin n → ℕ
  spectrum : ∀ v : Fin n, ∀ t : ℕ,
    (∃ e ∈ edges, color e = t ∧ v ∈ ({e.1, e.2} : Finset (Fin n))) ↔
      first v ≤ t ∧ t < stop v

def wishpool_target_prop : Prop :=
  ∀ g : ℕ, 1 ≤ g → Odd g →
    IsGreatest
      {w : ℕ | 0 < w ∧
        ∃ G : LinIntervalColoring (3 * g) w,
          (SimpleGraph.fromRel (fun u v : Fin (3 * g) => (u, v) ∈ G.edges)).CliqueFree 7}
      (5 * g - 3)
