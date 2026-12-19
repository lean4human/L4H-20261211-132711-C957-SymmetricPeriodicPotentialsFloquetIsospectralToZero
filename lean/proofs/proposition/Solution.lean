import Target

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro H
  have h := H 4 (by norm_num)
  simp only at h
  obtain ⟨V, ⟨i, hi⟩, hsym, hpoly⟩ := h
  have h03 : V 3 = V 0 := (hsym 0 3 (by decide)).symm
  have h12 : V 2 = V 1 := (hsym 1 2 (by decide)).symm
  have ev : ∀ t : ℂ, _ := fun t => congrArg (Polynomial.evalRingHom t) hpoly
  have e0 := ev 0
  have e1 := ev 1
  have em := ev (-1)
  have e2 := ev 2
  clear ev hpoly
  simp only [RingHom.map_det] at e0 e1 em e2
  simp only [Matrix.map] at e0 e1 em e2
  simp [Matrix.det_succ_row_zero, Fin.sum_univ_succ, Fin.succAbove, RingHom.mapMatrix_apply,
    Matrix.sub_apply, Matrix.smul_apply, Matrix.one_apply, h03, h12] at e0 e1 em e2
  have s : V 0 + V 1 = 0 := by linear_combination (e2 - 3 * e1 + 3 * e0 - em) / (-12)
  have c : V 0 ^ 2 + 4 * V 0 * V 1 + V 1 ^ 2 = 0 := by linear_combination (e1 + em - 2 * e0) / 2
  have a0 : V 0 ^ 2 = 0 := by
    linear_combination (-1 / 2 : ℂ) * c + ((3 / 2) * V 0 + (1 / 2) * V 1) * s
  have v0 : V 0 = 0 := pow_eq_zero_iff two_ne_zero |>.mp a0
  have v1 : V 1 = 0 := by linear_combination s - v0
  fin_cases i <;> simp_all
