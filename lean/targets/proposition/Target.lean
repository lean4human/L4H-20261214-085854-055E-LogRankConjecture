import Mathlib

def wishpool_target_prop : Prop := (
∃ C > (0 : ℝ), ∃ c > (0 : ℝ),
  ∀ (X Y : Type) [Fintype X] [Fintype Y] (f : X → Y → Bool),
    let leaves : Set (X → Y → Bool) :=
      {g | ∃ output : Bool, g = (fun _ _ => output)}
    let computableWithin : ℕ → Set (X → Y → Bool) :=
      Nat.rec (motive := fun _ => Set (X → Y → Bool)) leaves
        (fun _ shallower =>
          {g | g ∈ leaves ∨
            (∃ (message : X → Bool) (branches : Bool → X → Y → Bool),
              (∀ b : Bool, branches b ∈ shallower) ∧
                g = (fun x y => branches (message x) x y)) ∨
            (∃ (message : Y → Bool) (branches : Bool → X → Y → Bool),
              (∀ b : Bool, branches b ∈ shallower) ∧
                g = (fun x y => branches (message y) x y))})
    let depth : ℕ := sInf {d : ℕ | f ∈ computableWithin d}
    let matrix : Matrix X Y ℝ := fun x y => if f x y then 1 else 0
    (depth : ℝ) ≤ C * (Real.logb 2 (matrix.rank : ℝ)) ^ c + C
)
