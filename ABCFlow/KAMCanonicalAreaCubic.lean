/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMCanonicalAreaQuadratic

/-! Four actual ordered area cubic entries from the compact raw packet.
The already identified area Hessian supplies shared correction terms.
No raw cubic permutation or global analyticity of the return map is assumed. -/
set_option autoImplicit false
noncomputable section

namespace ABCFlow.KAM.AnalyticAreaReturnNeighborhood
open LocalJet
variable {c : Core} {m : Plane} {T : ℝ}

def rawCubic (N : AnalyticAreaReturnNeighborhood c m T) : Fin 4 → Plane :=
  ![third N.returnMap m (fluxAxis 0) (fluxAxis 0) (fluxAxis 0),
    third N.returnMap m (fluxAxis 0) (fluxAxis 0) (fluxAxis 1),
    third N.returnMap m (fluxAxis 0) (fluxAxis 1) (fluxAxis 1),
    third N.returnMap m (fluxAxis 1) (fluxAxis 1) (fluxAxis 1)]
def inverseRawCubic (N : AnalyticAreaReturnNeighborhood c m T) : Fin 4 → Plane :=
  let r := densityReciprocal c m
  ![r^3 • N.rawCubic 0,r^2 • N.rawCubic 1,r • N.rawCubic 2,N.rawCubic 3]
def fluxTransformedCubic (N : AnalyticAreaReturnNeighborhood c m T) : Fin 4 → Plane :=
  let r := densityReciprocal c m
  ![![r^2*(N.rawCubic 0) 0,r^3*(N.rawCubic 0) 1],
    ![r*(N.rawCubic 1) 0,r^2*(N.rawCubic 1) 1],
    ![(N.rawCubic 2) 0,r*(N.rawCubic 2) 1],
    ![density c m*(N.rawCubic 3) 0,(N.rawCubic 3) 1]]
def canonicalCubic (N : AnalyticAreaReturnNeighborhood c m T) : Fin 4 → Plane :=
  let E := second (straighten c (m 0)) m
  let J := third (straighten c (m 0)) m
  let V := N.inverseRawColumn; let h := N.inverseRawHessian
  let B := N.canonicalHessian; let L := N.canonicalLinear 0
  let r := densityReciprocal c m
  let e00 := densityA c m*r^2; let e01 := densityB c m*r
  ![J (V 0) (V 0) (V 0) + (3 : ℝ) • E (h 0) (V 0) + N.fluxTransformedCubic 0 -
      (3*e00) • B 0 - (densityAA c m*r^3) • L,
    J (V 0) (V 0) (V 1) + E (h 0) (V 1) + (2 : ℝ) • E (h 1) (V 0) + N.fluxTransformedCubic 1 -
      e00 • B 1 - (2*e01) • B 0 - (densityAB c m*r^2) • L,
    J (V 0) (V 1) (V 1) + (2 : ℝ) • E (h 1) (V 1) + E (h 2) (V 0) + N.fluxTransformedCubic 2 -
      (2*e01) • B 1 - (densityBB c m*r) • L,
    J (V 1) (V 1) (V 1) + (3 : ℝ) • E (h 2) (V 1) + N.fluxTransformedCubic 3]

theorem raw_inverse_cubic (N : AnalyticAreaReturnNeighborhood c m T) :
    third N.returnMap m (coreFluxInverse c m (fluxAxis 0))
      (coreFluxInverse c m (fluxAxis 0)) (coreFluxInverse c m (fluxAxis 0)) = N.inverseRawCubic 0 ∧
    third N.returnMap m (coreFluxInverse c m (fluxAxis 0))
      (coreFluxInverse c m (fluxAxis 0)) (coreFluxInverse c m (fluxAxis 1)) = N.inverseRawCubic 1 ∧
    third N.returnMap m (coreFluxInverse c m (fluxAxis 0))
      (coreFluxInverse c m (fluxAxis 1)) (coreFluxInverse c m (fluxAxis 1)) = N.inverseRawCubic 2 ∧
    third N.returnMap m (coreFluxInverse c m (fluxAxis 1))
      (coreFluxInverse c m (fluxAxis 1)) (coreFluxInverse c m (fluxAxis 1)) = N.inverseRawCubic 3 := by
  obtain ⟨h0,h1⟩ := coreFluxInverse_basis c m
  refine ⟨?_,?_,?_,?_⟩ <;>
    simp only [h0,h1,third,map_smul,smul_apply,smul_smul,inverseRawCubic,rawCubic,pow_succ,pow_zero,one_mul,mul_assoc]
  all_goals rfl

theorem flux_transformed_cubic (N : AnalyticAreaReturnNeighborhood c m T)
    (hm : m ∈ fluxBox c) (j : Fin 4) :
    fderiv ℝ (straighten c (m 0)) m (N.inverseRawCubic j) = N.fluxTransformedCubic j := by
  fin_cases j
  · change fderiv ℝ (straighten c (m 0)) m ((densityReciprocal c m)^3 • N.rawCubic 0) =
      ![(densityReciprocal c m)^2*(N.rawCubic 0) 0,(densityReciprocal c m)^3*(N.rawCubic 0) 1]
    simpa using straighten_derivative_scaled c m hm 2 (N.rawCubic 0)
  · change fderiv ℝ (straighten c (m 0)) m ((densityReciprocal c m)^2 • N.rawCubic 1) =
      ![densityReciprocal c m*(N.rawCubic 1) 0,(densityReciprocal c m)^2*(N.rawCubic 1) 1]
    simpa using straighten_derivative_scaled c m hm 1 (N.rawCubic 1)
  · change fderiv ℝ (straighten c (m 0)) m (densityReciprocal c m • N.rawCubic 2) =
      ![(N.rawCubic 2) 0,densityReciprocal c m*(N.rawCubic 2) 1]
    simpa using straighten_derivative_scaled c m hm 0 (N.rawCubic 2)
  · exact straighten_core_fderiv c m (N.rawCubic 3)

private theorem second_smul_left (f : Plane → Plane) (x u v : Plane) (a : ℝ) :
    second f x (a • u) v = a • second f x u v := by simp [second]
private theorem second_smul_right (f : Plane → Plane) (x u v : Plane) (a : ℝ) :
    second f x u (a • v) = a • second f x u v := by simp [second]
private theorem second_zero_left (f : Plane → Plane) (x v : Plane) : second f x 0 v = 0 := by simp [second]
private theorem second_zero_right (f : Plane → Plane) (x u : Plane) : second f x u 0 = 0 := by simp [second]

private theorem third_inverse_equation (N : AnalyticAreaReturnNeighborhood c m T)
    (hm : m ∈ fluxBox c) (hP : AnalyticAt ℝ N.returnMap m) (a b d : Fin 2) :
    let S := straighten c (m 0); let z := S m; let U := coreFluxInverse c m
    third (N.areaReturn : Plane → Plane) z (fluxAxis a) (fluxAxis b) (fluxAxis d) +
      second (N.areaReturn : Plane → Plane) z (second S m (U (fluxAxis a)) (U (fluxAxis b))) (fluxAxis d) +
      second (N.areaReturn : Plane → Plane) z (fluxAxis b) (second S m (U (fluxAxis a)) (U (fluxAxis d))) +
      second (N.areaReturn : Plane → Plane) z (fluxAxis a) (second S m (U (fluxAxis b)) (U (fluxAxis d))) +
      fderiv ℝ N.areaReturn z (third S m (U (fluxAxis a)) (U (fluxAxis b)) (U (fluxAxis d))) =
    third S m (N.inverseRawColumn a) (N.inverseRawColumn b) (N.inverseRawColumn d) +
      second S m (second N.returnMap m (U (fluxAxis a)) (U (fluxAxis b))) (N.inverseRawColumn d) +
      second S m (N.inverseRawColumn b) (second N.returnMap m (U (fluxAxis a)) (U (fluxAxis d))) +
      second S m (N.inverseRawColumn a) (second N.returnMap m (U (fluxAxis b)) (U (fluxAxis d))) +
      fderiv ℝ S m (third N.returnMap m (U (fluxAxis a)) (U (fluxAxis b)) (U (fluxAxis d))) := by
  have h := N.third_intertwining hP (coreFluxInverse c m (fluxAxis a))
    (coreFluxInverse c m (fluxAxis b)) (coreFluxInverse c m (fluxAxis d))
  dsimp only at h ⊢
  rw [straighten_core_right_inverse c m hm,straighten_core_right_inverse c m hm,
    straighten_core_right_inverse c m hm,N.raw_inverse_column,N.raw_inverse_column,N.raw_inverse_column] at h
  exact h

theorem area_cubic_canonical (N : AnalyticAreaReturnNeighborhood c m T)
    (hm : m ∈ fluxBox c) (hP : AnalyticAt ℝ N.returnMap m) :
    third (N.areaReturn : Plane → Plane) (straighten c (m 0) m)
      (fluxAxis 0) (fluxAxis 0) (fluxAxis 0) = N.canonicalCubic 0 ∧
    third (N.areaReturn : Plane → Plane) (straighten c (m 0) m)
      (fluxAxis 0) (fluxAxis 0) (fluxAxis 1) = N.canonicalCubic 1 ∧
    third (N.areaReturn : Plane → Plane) (straighten c (m 0) m)
      (fluxAxis 0) (fluxAxis 1) (fluxAxis 1) = N.canonicalCubic 2 ∧
    third (N.areaReturn : Plane → Plane) (straighten c (m 0) m)
      (fluxAxis 1) (fluxAxis 1) (fluxAxis 1) = N.canonicalCubic 3 := by
  have hH00 : second N.returnMap m (coreFluxInverse c m (fluxAxis 0))
      (coreFluxInverse c m (fluxAxis 0)) = N.inverseRawHessian 0 := N.raw_inverse_hessian 0
  have hH01 : second N.returnMap m (coreFluxInverse c m (fluxAxis 0))
      (coreFluxInverse c m (fluxAxis 1)) = N.inverseRawHessian 1 := N.raw_inverse_hessian 1
  have hH11 : second N.returnMap m (coreFluxInverse c m (fluxAxis 1))
      (coreFluxInverse c m (fluxAxis 1)) = N.inverseRawHessian 2 := N.raw_inverse_hessian 2
  obtain ⟨hK000,hK001,hK011,hK111⟩ := N.raw_inverse_cubic
  obtain ⟨hE00,hE01,hE11⟩ := straighten_second_inverse_basis c m
  obtain ⟨hJ000,hJ001,hJ011,hJ111⟩ := straighten_third_inverse_basis c m
  have hB00 : second (N.areaReturn : Plane → Plane) (straighten c (m 0) m)
      (fluxAxis 0) (fluxAxis 0) = N.canonicalHessian 0 := N.area_hessian_canonical hm hP 0
  have hB01 : second (N.areaReturn : Plane → Plane) (straighten c (m 0) m)
      (fluxAxis 0) (fluxAxis 1) = N.canonicalHessian 1 := N.area_hessian_canonical hm hP 1
  have hA : ContDiffAt ℝ 2 (N.areaReturn : Plane → Plane) (straighten c (m 0) m) :=
    (N.regular _ N.core_in_domain).1.contDiffAt
  have hB10 : second (N.areaReturn : Plane → Plane) (straighten c (m 0) m)
      (fluxAxis 1) (fluxAxis 0) = N.canonicalHessian 1 :=
    ((hA.isSymmSndFDerivAt (by norm_num)).eq (fluxAxis 1) (fluxAxis 0)).trans hB01
  have hL0 := N.area_linear_canonical hm hP 0
  have hE (u v : Plane) : second (straighten c (m 0)) m u v = second (straighten c (m 0)) m v u := by
    have hf : ContDiffAt ℝ 2 (straighten c (m 0)) m := (straighten_analyticAt c (m 0) m).contDiffAt
    exact (hf.isSymmSndFDerivAt (by norm_num)).eq u v
  have h000 := N.third_inverse_equation hm hP 0 0 0
  have h001 := N.third_inverse_equation hm hP 0 0 1
  have h011 := N.third_inverse_equation hm hP 0 1 1
  have h111 := N.third_inverse_equation hm hP 1 1 1
  dsimp only at h000 h001 h011 h111
  simp only [hH00,hH01,hH11,hK000,hK001,hK011,hK111,N.flux_transformed_cubic hm,
    hE00,hE01,hE11,hJ000,hJ001,hJ011,hJ111,
    second_smul_left,second_smul_right,second_zero_left,second_zero_right,
    map_smul,map_zero,add_zero,hB00,hB01,hB10,hL0,
    hE (N.inverseRawColumn 0) (N.inverseRawHessian 0),
    hE (N.inverseRawColumn 0) (N.inverseRawHessian 1),
    hE (N.inverseRawColumn 1) (N.inverseRawHessian 1),
    hE (N.inverseRawColumn 0) (N.inverseRawHessian 2),
    hE (N.inverseRawColumn 1) (N.inverseRawHessian 2)] at h000 h001 h011 h111
  refine ⟨?_,?_,?_,?_⟩
  · change third (N.areaReturn : Plane → Plane) (straighten c (m 0) m)
      (fluxAxis 0) (fluxAxis 0) (fluxAxis 0) =
      third (straighten c (m 0)) m (N.inverseRawColumn 0) (N.inverseRawColumn 0) (N.inverseRawColumn 0) +
      (3 : ℝ) • second (straighten c (m 0)) m (N.inverseRawHessian 0) (N.inverseRawColumn 0) +
      N.fluxTransformedCubic 0 - (3*(densityA c m*densityReciprocal c m^2)) • N.canonicalHessian 0 -
      (densityAA c m*densityReciprocal c m^3) • N.canonicalLinear 0
    ext i
    have h := congrFun h000 i
    simp only [Pi.add_apply,Pi.sub_apply,Pi.smul_apply,smul_eq_mul] at h ⊢
    linear_combination h
  · change third (N.areaReturn : Plane → Plane) (straighten c (m 0) m)
      (fluxAxis 0) (fluxAxis 0) (fluxAxis 1) =
      third (straighten c (m 0)) m (N.inverseRawColumn 0) (N.inverseRawColumn 0) (N.inverseRawColumn 1) +
      second (straighten c (m 0)) m (N.inverseRawHessian 0) (N.inverseRawColumn 1) +
      (2 : ℝ) • second (straighten c (m 0)) m (N.inverseRawHessian 1) (N.inverseRawColumn 0) +
      N.fluxTransformedCubic 1 - (densityA c m*densityReciprocal c m^2) • N.canonicalHessian 1 -
      (2*(densityB c m*densityReciprocal c m)) • N.canonicalHessian 0 -
      (densityAB c m*densityReciprocal c m^2) • N.canonicalLinear 0
    ext i
    have h := congrFun h001 i
    simp only [Pi.add_apply,Pi.sub_apply,Pi.smul_apply,smul_eq_mul] at h ⊢
    linear_combination h
  · change third (N.areaReturn : Plane → Plane) (straighten c (m 0) m)
      (fluxAxis 0) (fluxAxis 1) (fluxAxis 1) =
      third (straighten c (m 0)) m (N.inverseRawColumn 0) (N.inverseRawColumn 1) (N.inverseRawColumn 1) +
      (2 : ℝ) • second (straighten c (m 0)) m (N.inverseRawHessian 1) (N.inverseRawColumn 1) +
      second (straighten c (m 0)) m (N.inverseRawHessian 2) (N.inverseRawColumn 0) +
      N.fluxTransformedCubic 2 - (2*(densityB c m*densityReciprocal c m)) • N.canonicalHessian 1 -
      (densityBB c m*densityReciprocal c m) • N.canonicalLinear 0
    ext i
    have h := congrFun h011 i
    simp only [Pi.add_apply,Pi.sub_apply,Pi.smul_apply,smul_eq_mul] at h ⊢
    linear_combination h
  · change third (N.areaReturn : Plane → Plane) (straighten c (m 0) m)
      (fluxAxis 1) (fluxAxis 1) (fluxAxis 1) =
      third (straighten c (m 0)) m (N.inverseRawColumn 1) (N.inverseRawColumn 1) (N.inverseRawColumn 1) +
      (3 : ℝ) • second (straighten c (m 0)) m (N.inverseRawHessian 2) (N.inverseRawColumn 1) +
      N.fluxTransformedCubic 3
    ext i
    have h := congrFun h111 i
    simp only [Pi.add_apply,Pi.sub_apply,Pi.smul_apply,smul_eq_mul] at h ⊢
    linear_combination h

end ABCFlow.KAM.AnalyticAreaReturnNeighborhood

