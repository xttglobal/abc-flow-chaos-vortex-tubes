/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.CoreIOriginalBoxField
import ABCFlow.CoreIShootingUniqueness
set_option autoImplicit false
set_option maxRecDepth 65536
set_option maxHeartbeats 8000000
noncomputable section
namespace ABCFlow.KAMCoreIOriginalBox
open KAM Set CoreIShootingUniqueness
def inverse : Fin 3 → RationalVector := ![![(-183974277 : ℚ) / 1073741824, (-268439575 : ℚ) / 536870912, (50207175 : ℚ) / 1073741824], ![(-17599955 : ℚ) / 1073741824, (-51360705 : ℚ) / 1073741824, (-536870893 : ℚ) / 1073741824], ![(18011641 : ℚ) / 33554432, (66969951 : ℚ) / 1073741824, (0 : ℚ) / 1]]
def errorBox : Fin 3 → Fin 3 → RationalInterval := ![![⟨(-287067 : ℚ) / 1048576, (287067 : ℚ) / 1048576⟩, ⟨(-134377 : ℚ) / 524288, (134377 : ℚ) / 524288⟩, ⟨(-76951 : ℚ) / 524288, (76951 : ℚ) / 524288⟩], ![⟨(-218471 : ℚ) / 1048576, (218471 : ℚ) / 1048576⟩, ⟨(-102643 : ℚ) / 524288, (102643 : ℚ) / 524288⟩, ⟨(-112495 : ℚ) / 1048576, (112495 : ℚ) / 1048576⟩], ![⟨(-50443 : ℚ) / 262144, (50443 : ℚ) / 262144⟩, ⟨(-5879 : ℚ) / 32768, (5879 : ℚ) / 32768⟩, ⟨(-21859 : ℚ) / 262144, (21859 : ℚ) / 262144⟩]]
def axes : Fin 2 → RationalVector := ![![0,1,0],![0,0,1]]
def tangentBox : Fin 2 → JetChecker.Box := ![tangent103_0.outputBox,tangent103_1.outputBox]
def columnBox (i : Fin 3) : Fin 3 → RationalInterval :=
  ![(rowTimeBox (inverse i) smallState104.remainderFrame (tangentBox 0) delta).add
      (RationalInterval.point (-DoubletonObservable.dot (inverse i) (axes 0))),
    (rowTimeBox (inverse i) smallState104.remainderFrame (tangentBox 1) delta).add
      (RationalInterval.point (-DoubletonObservable.dot (inverse i) (axes 1))),
    rationalRowBox (inverse i) Small.fieldBox]
def errorCandidate (i j : Fin 3) : RationalInterval :=
  (RationalInterval.point (if i=j then 1 else 0)).add ((columnBox i j).neg)

theorem error_gate (i j : Fin 3) : (errorCandidate i j).Included (errorBox i j) := by
  fin_cases i <;> fin_cases j <;> decide +kernel
theorem norm_gate (i : Fin 3) : ∑ j, TrigInterval.magnitude (errorBox i j) ≤ (3/4 : ℚ) := by
  fin_cases i <;> decide +kernel

def domain : Set Space := {x | (∀ j, plane x j ∈ smallSourceBox j) ∧
  |time x-(centerTime : ℝ)| ≤ (delta : ℝ)}

theorem domain_convex : Convex ℝ domain := by
  intro x hx y hy a b ha hb hab
  constructor
  · intro j
    have hX := hx.1 j
    have hY := hy.1 j
    change (smallSourceBox j).lo ≤ plane (a • x+b • y) j ∧
      plane (a • x+b • y) j ≤ (smallSourceBox j).hi
    have he : plane (a • x+b • y) j = a*plane x j+b*plane y j := by
      fin_cases j <;> simp [plane]
    rw [he]
    change (smallSourceBox j).lo ≤ plane x j ∧ plane x j ≤ (smallSourceBox j).hi at hX
    change (smallSourceBox j).lo ≤ plane y j ∧ plane y j ≤ (smallSourceBox j).hi at hY
    exact (convex_Icc ((smallSourceBox j).lo : ℝ) ((smallSourceBox j).hi : ℝ)) hX hY ha hb hab
  · have hX := abs_le.mp hx.2
    have hY := abs_le.mp hy.2
    have he : time (a • x+b • y) = a*time x+b*time y := by simp [time]; ring
    rw [he]
    apply abs_le.mpr
    have hc := (convex_Icc (-(delta : ℝ)) (delta : ℝ)) hX hY ha hb hab
    have he2 : a*(time x-(centerTime : ℝ))+
        b*(time y-(centerTime : ℝ)) =
        a*time x+b*time y-(centerTime : ℝ) := by
      rw [mul_sub,mul_sub]
      nlinarith [congrArg (fun r : ℝ => r*(centerTime : ℝ)) hab]
    change -↑delta ≤ a*(time x-↑centerTime)+b*(time y-↑centerTime) ∧
      a*(time x-↑centerTime)+b*(time y-↑centerTime) ≤ ↑delta at hc
    rwa [he2] at hc

theorem column_mem (x : Space) (hx : x ∈ domain) (i j : Fin 3) :
    rationalRow (inverse i) (fderiv ℝ shooting x (Pi.single j 1)) ∈ columnBox i j := by
  obtain ⟨v,hv,hvm⟩ := small_source_preimage (plane x) hx.1
  have he : start v = source x := by rw [start,hvm]; rfl
  have h0 := tangent0_final v hv
  have h1 := tangent1_final v hv
  rw [he] at h0 h1
  have h0' := row_time_mem (inverse i) smallState104.remainderFrame (source x) (e₁ .i)
    h0 (by decide +kernel : 0 ≤ delta) (by decide +kernel : delta < 1/2) hx.2
  have h1' := row_time_mem (inverse i) smallState104.remainderFrame (source x) (e₂ .i)
    h1 (by decide +kernel : 0 ≤ delta) (by decide +kernel : delta < 1/2) hx.2
  have ha (k : Fin 2) : rationalRow (inverse i) (![e₁ .i,e₂ .i] k) =
      (DoubletonObservable.dot (inverse i) (axes k) : ℝ) := by
    fin_cases k <;> simp [rationalRow_apply,DoubletonObservable.dot,axes,e₁,e₂,
      Fin.sum_univ_three]
  rw [shooting_columns]
  fin_cases j
  · change rationalRow (inverse i) (_-e₁ .i) ∈ (rowTimeBox _ _ _ _).add _
    have ha0 : rationalRow (inverse i) (e₁ .i) = (DoubletonObservable.dot (inverse i) (axes 0) : ℝ) := by
      simpa only [Matrix.cons_val_zero] using ha 0
    rw [map_sub,ha0]
    simpa only [Rat.cast_neg,sub_eq_add_neg,tangentBox,Matrix.cons_val_zero] using RationalInterval.add_mem h0'
      (RationalInterval.mem_point (-DoubletonObservable.dot (inverse i) (axes 0)))
  · change rationalRow (inverse i) (_-e₂ .i) ∈ (rowTimeBox _ _ _ _).add _
    have ha1 : rationalRow (inverse i) (e₂ .i) = (DoubletonObservable.dot (inverse i) (axes 1) : ℝ) := by
      simpa only [Matrix.cons_val_one,Matrix.cons_val_zero] using ha 1
    rw [map_sub,ha1]
    simpa only [Rat.cast_neg,sub_eq_add_neg,tangentBox,Matrix.cons_val_one,Matrix.cons_val_zero] using RationalInterval.add_mem h1'
      (RationalInterval.mem_point (-DoubletonObservable.dot (inverse i) (axes 1)))
  · exact rationalRowBox_mem (inverse i) (Small.original_field_mem (plane x) hx.1 (time x) hx.2)

theorem derivative_error_mem (x : Space) (hx : x ∈ domain) (i j : Fin 3) :
    (ContinuousLinearMap.id ℝ Space-(preconditioner inverse).comp (fderiv ℝ shooting x))
      (Pi.single j 1) i ∈ errorBox i j := by
  have h := RationalInterval.mem_of_included (error_gate i j)
    (RationalInterval.add_mem (RationalInterval.mem_point (if i=j then 1 else 0))
      (RationalInterval.neg_mem (column_mem x hx i j)))
  by_cases hij : i=j
  · simpa [preconditioner,Pi.single_apply,eq_comm,sub_eq_add_neg,hij] using h
  · simpa [preconditioner,Pi.single_apply,eq_comm,sub_eq_add_neg,hij] using h

theorem derivative_norm_bound (x : Space) (hx : x ∈ domain) :
    ‖ContinuousLinearMap.id ℝ Space-(preconditioner inverse).comp (fderiv ℝ shooting x)‖ ≤
      (3/4 : ℝ) := by
  apply matrix_norm_le _ (fun i j => (TrigInterval.magnitude (errorBox i j) : ℝ)) _ (by norm_num)
  · intro i j
    exact TrigInterval.abs_le_magnitude (derivative_error_mem x hx i j)
  · intro i
    have h : ((∑ j, TrigInterval.magnitude (errorBox i j) : ℚ) : ℝ) ≤ ((3/4 : ℚ) : ℝ) :=
      Rat.cast_le.mpr (norm_gate i)
    simpa only [Rat.cast_sum,Rat.cast_div,Rat.cast_one,Rat.cast_ofNat] using h

theorem shooting_zero_unique {x y : Space} (hx : x ∈ domain) (hy : y ∈ domain)
    (hxc : shooting x=0) (hyc : shooting y=0) : x=y :=
  closing_unique inverse domain domain_convex (3/4) (by norm_num) (by norm_num)
    derivative_norm_bound hx hy hxc hyc

def encode (m : Plane) (T : ℝ) : Space := ![m 0,m 1,T/Real.pi]
theorem plane_encode (m : Plane) (T : ℝ) : plane (encode m T)=m := by
  ext j; fin_cases j <;> rfl
theorem time_encode (m : Plane) (T : ℝ) : time (encode m T)=T := by
  simp [encode,time,Real.pi_ne_zero,div_eq_mul_inv,mul_comm,mul_left_comm]
theorem source_encode (m : Plane) (T : ℝ) : source (encode m T)=Real.pi • chart .i m := by
  rw [source,plane_encode]
theorem encode_mem (m : Plane) (T : ℝ) (hm : ∀ j, m j ∈ smallSourceBox j)
    (hT : |T-(centerTime : ℝ)| ≤ (delta : ℝ)) : encode m T ∈ domain := by
  exact ⟨by simpa only [plane_encode] using hm,by simpa only [time_encode] using hT⟩
theorem shooting_encode_zero (m : Plane) (T : ℝ)
    (hc : coverFlow T (Real.pi • chart .i m)=Real.pi • chart .i m+deck (winding .i)) :
    shooting (encode m T)=0 := by
  rw [shooting,time_encode,source_encode,hc]
  simp

theorem small_box_closing_unique (m n : Plane) (T U : ℝ)
    (hm : ∀ j, m j ∈ smallSourceBox j) (hn : ∀ j, n j ∈ smallSourceBox j)
    (hT : |T-(centerTime : ℝ)| ≤ (delta : ℝ))
    (hU : |U-(centerTime : ℝ)| ≤ (delta : ℝ))
    (hcT : coverFlow T (Real.pi • chart .i m)=Real.pi • chart .i m+deck (winding .i))
    (hcU : coverFlow U (Real.pi • chart .i n)=Real.pi • chart .i n+deck (winding .i)) :
    m=n ∧ T=U := by
  have h := shooting_zero_unique (encode_mem m T hm hT) (encode_mem n U hn hU)
    (shooting_encode_zero m T hcT) (shooting_encode_zero n U hcU)
  exact ⟨by simpa only [plane_encode] using congrArg plane h,
    by simpa only [time_encode] using congrArg time h⟩

end ABCFlow.KAMCoreIOriginalBox
