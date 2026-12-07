-- trureturing-ref: 2a18e828bc7b15ae071a647b3d99409b5c09c921
import Target
import D5.S3.Combinatorics.Permutation.KageyInversionFirstLetter

private theorem inversions_agree :
    (List.rec (motive := fun _ : List ℕ => ℕ) 0
      (fun x xs acc => acc + xs.countP (fun y => decide (y < x)))) =
    D5.S1.Digit.Carry.ListInversions.inv := by
  funext w
  induction w with
  | nil => rfl
  | cons x xs ih =>
    simp only [D5.S1.Digit.Carry.ListInversions.inv, ih]

theorem wishpool_solution : wishpool_target_prop := by
  unfold wishpool_target_prop
  dsimp only
  rw [inversions_agree]
  exact D5.S3.Combinatorics.Permutation.KageyInversionFirstLetter.result
