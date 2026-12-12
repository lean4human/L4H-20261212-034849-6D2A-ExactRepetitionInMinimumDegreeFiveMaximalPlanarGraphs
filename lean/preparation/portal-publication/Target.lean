import Mathlib

/-- A plane drawing by simple arcs. Each edge is indexed by its increasing pair of endpoints. -/
def HasNoncrossingPlaneDrawing {n : ℕ} (G : SimpleGraph (Fin n)) : Prop :=
  ∃ point : Fin n → ℝ × ℝ,
    Function.Injective point ∧
    ∃ arc : Fin n → Fin n → Set.Icc (0 : ℝ) 1 → ℝ × ℝ,
      (∀ u v, u < v → G.Adj u v →
        Continuous (arc u v) ∧ Function.Injective (arc u v) ∧
        arc u v ⟨0, ⟨le_rfl, zero_le_one⟩⟩ = point u ∧
        arc u v ⟨1, ⟨zero_le_one, le_rfl⟩⟩ = point v ∧
        (∀ t w, arc u v t = point w → w = u ∨ w = v)) ∧
      (∀ u v x y, u < v → x < y → G.Adj u v → G.Adj x y →
        (u ≠ x ∨ v ≠ y) → ∀ t s, arc u v t = arc x y s →
          ∃ w, (w = u ∨ w = v) ∧ (w = x ∨ w = y) ∧ arc u v t = point w)

def IsEdgeMaximalPlanar {n : ℕ} (G : SimpleGraph (Fin n)) : Prop :=
  HasNoncrossingPlaneDrawing G ∧
    ∀ H : SimpleGraph (Fin n), G ≤ H → HasNoncrossingPlaneDrawing H → H = G

noncomputable def planarGraphVertexDegree {n : ℕ} (G : SimpleGraph (Fin n))
    (v : Fin n) : ℕ :=
  Nat.card {w : Fin n // G.Adj v w}

def HasMinimumDegreeFive {n : ℕ} (G : SimpleGraph (Fin n)) : Prop :=
  (∀ v, 5 ≤ planarGraphVertexDegree G v) ∧ ∃ v, planarGraphVertexDegree G v = 5

noncomputable def planarGraphRepetitionNumber {n : ℕ} (G : SimpleGraph (Fin n)) : ℕ :=
  (Finset.univ : Finset (Fin n)).sup fun v =>
    Nat.card {w : Fin n // planarGraphVertexDegree G w = planarGraphVertexDegree G v}

def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 48 < n → 3 ∣ n →
    (∃ G : SimpleGraph (Fin n),
      IsEdgeMaximalPlanar G ∧ HasMinimumDegreeFive G ∧
        planarGraphRepetitionNumber G = (n + 12) / 3) ∧
    (∀ G : SimpleGraph (Fin n), IsEdgeMaximalPlanar G → HasMinimumDegreeFive G →
      (n + 12) / 3 ≤ planarGraphRepetitionNumber G)
