theorem fem_defect_robustness_margin
    (h k delta margin : Nat)
    (h_sq_le_delta : h * h ≤ delta)
    (gain_budget : k * delta ≤ margin) :
    k * (h * h) ≤ margin := by
  have scaled_defect : k * (h * h) ≤ k * delta :=
    Nat.mul_le_mul (Nat.le_refl k) h_sq_le_delta
  exact Nat.le_trans scaled_defect gain_budget