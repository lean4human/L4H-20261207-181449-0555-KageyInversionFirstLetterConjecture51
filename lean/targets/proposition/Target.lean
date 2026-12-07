import Mathlib.Algebra.BigOperators.Expect
import Mathlib.Data.Fintype.Perm

def wishpool_target_prop : Prop := (
let word (n : ℕ) (π : Equiv.Perm (Fin n)) := List.ofFn (fun i => (π i).val + 1)
let inv : List ℕ → ℕ :=
  List.rec (motive := fun _ => ℕ) 0 (fun x xs acc => acc + xs.countP (fun y => decide (y < x)))
let fiber (n k : ℕ) : Finset (Equiv.Perm (Fin n)) := @Finset.filter (Equiv.Perm (Fin n)) (fun π => inv (word n π) = k) (fun π => Nat.decEq (inv (word n π)) k) Finset.univ
let M (n k : ℕ) := (fiber n k).card
∀ k n : ℕ, k < n →
  (∑ π ∈ fiber n k, ((word n π).headD 0 : ℚ)) / (M n k : ℚ) =
    (M (n + 1) k : ℚ) / (M n k : ℚ)
)
