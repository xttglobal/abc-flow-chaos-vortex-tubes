/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.LocalFieldAcceleration
import ABCFlow.QuadraticEvaluation

/-! C0 localization of an actual closing orbit. A rational covector eliminates
the other source parameter and the centre-time velocity. The scalar mean-value
argument retains the same trajectory and both doubleton remainder witnesses.
No derivative of the full source-domain flow is required. -/
set_option autoImplicit false
namespace ABCFlow.DoubletonClosingLocalization
open Set QuadraticDoubleton QuadraticStepCertificate RationalInterval

def timeBox (d : ℚ) : RationalInterval := (point 0).pad d

def timeError (a fm : RationalVector) (F : JetChecker.Box) (d : ℚ) : RationalInterval :=
  (point 0).add ((rowBox a (differenceBox F fm)).mul (timeBox d))

def localization (D0 D1 : Doubleton 2) (a fm : RationalVector)
    (F : JetChecker.Box) (d : ℚ) (shift : RationalInterval) : RationalInterval :=
  ((((point (rowValue a D0.center-rowValue a D1.center)).add shift).add
      (frameRowBox a D0.remainderFrame D0.remainderBox)).add
      (frameRowBox a D1.remainderFrame D1.remainderBox).neg).add (timeError a fm F d).neg

theorem time_increment_mem (a fm : RationalVector) (hz : rowValue a fm=0)
    (x : Space) (s : ℝ) {F : JetChecker.Box} {d : ℚ} (hd : 0≤d)
    (hF : ∀ t, |t-s|≤(d:ℝ) → ∀ i, field (coverFlow t x) i ∈ F i)
    {t : ℝ} (ht : |t-s|≤(d:ℝ)) :
    rationalRow a (coverFlow t x-coverFlow s x) ∈ timeError a fm F d := by
  have hd' : (0:ℝ)≤d := Rat.cast_nonneg.mpr hd
  have hm : rationalRow a (rationalVector fm)=0 := by
    rw [← rowValue_cast,hz,Rat.cast_zero]
  apply scalar_meanValue_mem (convex_Icc (s-(d:ℝ)) (s+(d:ℝ)))
    (fun u _ => ((rationalRow a).hasFDerivAt.comp_hasDerivAt u
      ((coverFlow_hasDerivAt x u).sub_const (coverFlow s x))).hasDerivWithinAt)
    (show s ∈ Icc (s-(d:ℝ)) (s+(d:ℝ)) from ⟨by linarith,by linarith⟩)
    (show t ∈ Icc (s-(d:ℝ)) (s+(d:ℝ)) from
      ⟨by linarith [(abs_le.mp ht).1],by linarith [(abs_le.mp ht).2]⟩)
    (by simpa only [Function.comp_apply,sub_self,map_zero,Rat.cast_zero] using mem_point 0)
  · intro u hu
    have hh := rowBox_mem a (differenceBox_mem
      (hF u (abs_le.mpr ⟨by linarith [hu.1],by linarith [hu.2]⟩)) fm)
    simpa only [map_sub,hm,sub_zero] using hh
  · apply pad_mem (mem_point 0)
    simpa only [Rat.cast_zero,sub_zero] using ht

theorem parameter_mem (D0 D1 : Doubleton 2) (a fm : RationalVector) (j : Fin 2)
    (hrow : ∀ k, rowValue a (D1.frame k)-rowValue a (D0.frame k)=if k=j then 1 else 0)
    (hz : rowValue a fm=0) {x : Space} {v : Plane} {s t : ℝ}
    (h0 : D0.MemAt v x) (h1 : D1.MemAt v (coverFlow s x))
    {F : JetChecker.Box} {d : ℚ} (hd : 0≤d)
    (hF : ∀ u, |u-s|≤(d:ℝ) → ∀ i, field (coverFlow u x) i ∈ F i)
    (ht : |t-s|≤(d:ℝ)) {w : Space} (hclose : coverFlow t x=x+w)
    {shift : RationalInterval} (hw : rationalRow a w ∈ shift) :
    v j ∈ localization D0 D1 a fm F d shift := by
  obtain ⟨_,η0,hη0,hx⟩ := h0
  obtain ⟨_,η1,hη1,hy⟩ := h1
  have hframes : rationalRow a (affineCombination D1.frame v)-
      rationalRow a (affineCombination D0.frame v)=v j := by
    have hr (k : Fin 2) : (rowValue a (D1.frame k):ℝ)-(rowValue a (D0.frame k):ℝ)=
        if k=j then 1 else 0 := by
      have hh := congrArg (fun q : ℚ => (q : ℝ)) (hrow k)
      by_cases hk : k=j <;> simpa [hk] using hh
    simp only [affineCombination,map_sum,map_smul,smul_eq_mul,← rowValue_cast]
    rw [← Finset.sum_sub_distrib]
    simp_rw [← mul_sub,hr]
    simp
  have he := congrArg (rationalRow a) hclose
  have hi : rationalRow a (coverFlow t x-coverFlow s x)=
      rationalRow a (coverFlow t x)-rationalRow a (coverFlow s x) := map_sub _ _ _
  rw [map_add] at he
  have hx' := congrArg (rationalRow a) hx
  have hy' := congrArg (rationalRow a) hy
  simp only [Doubleton.point,map_add,← rowValue_cast] at hx' hy'
  have hv : v j=
      ((rowValue a D0.center:ℝ)-(rowValue a D1.center:ℝ))+rationalRow a w+
        rationalRow a (affineCombination D0.remainderFrame η0)-
        rationalRow a (affineCombination D1.remainderFrame η1)-
        rationalRow a (coverFlow t x-coverFlow s x) := by linarith
  have hcenter : (rowValue a D0.center:ℝ)-(rowValue a D1.center:ℝ) ∈
      point (rowValue a D0.center-rowValue a D1.center) := by
    simpa only [Rat.cast_sub] using mem_point (rowValue a D0.center-rowValue a D1.center)
  rw [hv]
  simpa only [localization,sub_eq_add_neg] using add_mem (add_mem (add_mem (add_mem
    hcenter hw)
      (frameRowBox_mem a D0.remainderFrame hη0))
      (neg_mem (frameRowBox_mem a D1.remainderFrame hη1)))
      (neg_mem (time_increment_mem a fm hz x s hd hF ht))

end ABCFlow.DoubletonClosingLocalization
