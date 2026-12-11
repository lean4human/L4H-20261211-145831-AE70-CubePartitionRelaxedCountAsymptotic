import Mathlib

def wishpool_target_prop : Prop := by
  classical
  let BoxType (n : ℕ) := Fin 3 → Fin n
  let side (n : ℕ) (box : BoxType n) (axis : Fin 3) : ℕ := (box axis).val + 1
  let Multiplicities (n : ℕ) := BoxType n → Fin (n ^ 3 + 1)
  let relaxed (n : ℕ) (multiplicities : Multiplicities n) : Prop :=
    (∀ box : BoxType n, 0 < (multiplicities box).val →
      ∀ i j : Fin 3, i ≤ j → side n box i ≤ side n box j) ∧
    (Finset.sum (Finset.univ : Finset (Fin 3 → Fin n)) (fun box =>
      (multiplicities box).val * Finset.prod Finset.univ (side n box))) = n ^ 3
  let tiles (n : ℕ) (multiplicities : Multiplicities n) : Prop :=
    let Piece := Σ box : BoxType n, Fin (multiplicities box).val
    ∃ (origin : Piece → Fin 3 → ℕ) (orientation : Piece → Equiv.Perm (Fin 3)),
      (∀ (piece : Piece) (axis : Fin 3),
        origin piece axis + side n piece.1 (orientation piece axis) ≤ n) ∧
      (∀ cell : Fin 3 → Fin n, ∃! piece : Piece, ∀ axis : Fin 3,
        origin piece axis ≤ (cell axis).val ∧
        (cell axis).val < origin piece axis + side n piece.1 (orientation piece axis))
  let count (n : ℕ) (condition : Multiplicities n → Prop) : ℕ :=
    let all : Finset ((Fin 3 → Fin n) → Fin (n ^ 3 + 1)) := Finset.univ
    (all.filter condition).card
  exact Filter.Tendsto
    (fun n : ℕ =>
      (count n (fun m => relaxed n m ∧ tiles n m) : ℝ) /
        (count n (relaxed n) : ℝ))
    Filter.atTop (nhds (1 : ℝ))
