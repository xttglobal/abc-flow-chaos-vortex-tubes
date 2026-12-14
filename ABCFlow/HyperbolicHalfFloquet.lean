/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.HyperbolicHalfColumn0
import ABCFlow.HyperbolicHalfColumn1
import ABCFlow.HyperbolicHalfWindow
import ABCFlow.HyperbolicFloquetIntervals
set_option autoImplicit false
set_option maxHeartbeats 32000000
set_option maxRecDepth 65536
noncomputable section
namespace ABCFlow.HyperbolicHalf
open Set HyperbolicOrbit
open scoped Matrix
def parameterBox : RationalInterval := ⟨(49125006700076726416106599 : ℚ) / 109951162777600000000000000, (49125006700078925439362151 : ℚ) / 109951162777600000000000000⟩
def scaledSourceBox : JetChecker.Box := ![⟨(1 : ℚ) / 4, (1 : ℚ) / 4⟩, ⟨(49125006700076726416106599 : ℚ) / 109951162777600000000000000, (49125006700078925439362151 : ℚ) / 109951162777600000000000000⟩, ⟨(5850574688721074560637849 : ℚ) / 109951162777600000000000000, (5850574688723273583893401 : ℚ) / 109951162777600000000000000⟩]

def initialFieldBox : JetChecker.Box := ![⟨(157079632679489661923 : ℚ) / 200000000000000000000, (314159265358979323847 : ℚ) / 400000000000000000000⟩, ⟨(7716538007825520751806948134332404376439329877 : ℚ) / 5497558138880000000000000000000000000000000000, (15433076015651732347193492802735567364943514897 : ℚ) / 10995116277760000000000000000000000000000000000⟩, ⟨(919006123068225959923898920644655780247923627 : ℚ) / 5497558138880000000000000000000000000000000000, (1838012246137142763384119943348714520705233647 : ℚ) / 10995116277760000000000000000000000000000000000⟩]
def initialFieldWinding : Fin 3 → ℤ := ![0, 0, 0]
def initialFieldReflect : Fin 3 → Bool := ![false, false, false]
def initialFieldSin : Fin 3 → ScaledInterval := ![⟨854839645001009215045632, 854839645001009215111168⟩, ⟨1192073673229640032518144, 1192073673229803938971648⟩, ⟨201151671440943868674048, 201151671441020891627520⟩]
def initialFieldCos : Fin 3 → ScaledInterval := ![⟨854839645001009215045632, 854839645001009215111168⟩, ⟨201151671440909758627840, 201151671441055001673728⟩, ⟨1192073673229715607191552, 1192073673229728364298240⟩]
def initialFieldField : JetChecker.Box := ![⟨(3069330924086407679 : ℚ) / 9223372036854775808, (1534665462044051717 : ℚ) / 4611686018427387904⟩, ⟨(31233418552104565769 : ℚ) / 18446744073709551616, (7808354638026190107 : ℚ) / 4611686018427387904⟩, ⟨(31233418552103412591 : ℚ) / 18446744073709551616, (15616709276052956803 : ℚ) / 9223372036854775808⟩]
theorem initialField_sin_included (i : Fin 3) :
    (TrigInterval.reducedSin 32 (initialFieldBox i) (initialFieldWinding i) (initialFieldReflect i)).Included
      ((initialFieldSin i).toRational 1208925819614629174706176) := by
  apply (ScaledTrigInterval.reducedSin_included_iff 32 (initialFieldBox i) (initialFieldWinding i)
    (initialFieldReflect i) (initialFieldSin i) (by decide +kernel : 0 < 1208925819614629174706176)).mpr
  fin_cases i <;> decide +kernel
theorem initialField_cos_included (i : Fin 3) :
    (TrigInterval.reducedCos 32 (initialFieldBox i) (initialFieldWinding i) (initialFieldReflect i)).Included
      ((initialFieldCos i).toRational 1208925819614629174706176) := by
  apply (ScaledTrigInterval.reducedCos_included_iff 32 (initialFieldBox i) (initialFieldWinding i)
    (initialFieldReflect i) (initialFieldCos i) (by decide +kernel : 0 < 1208925819614629174706176)).mpr
  fin_cases i <;> decide +kernel
theorem initialField_field_mem {x : Space} (hx : ∀ i, x i ∈ initialFieldBox i) :
    ∀ i, field x i ∈ initialFieldField i := by
  have hs (j : Fin 3) := RationalInterval.mem_of_included (initialField_sin_included j)
    (TrigInterval.reducedSin_mem 32 (hx j) (initialFieldWinding j) (initialFieldReflect j))
  have hc (j : Fin 3) := RationalInterval.mem_of_included (initialField_cos_included j)
    (TrigInterval.reducedCos_mem 32 (hx j) (initialFieldWinding j) (initialFieldReflect j))
  intro i
  fin_cases i
  · exact RationalInterval.mem_of_included (by decide +kernel) (RationalInterval.add_mem (hs 2) (hc 1))
  · exact RationalInterval.mem_of_included (by decide +kernel) (RationalInterval.add_mem (hs 0) (hc 2))
  · exact RationalInterval.mem_of_included (by decide +kernel) (RationalInterval.add_mem (hs 1) (hc 0))

theorem parameter_mem (u : ℝ) (hu : u ∈ Icc (-1 : ℝ) 1) : parameter u ∈ parameterBox := by
  have h := RationalInterval.add_mem (RationalInterval.mem_point sourceMid)
    (RationalInterval.mul_mem (RationalInterval.mem_point sourceRadius) (parameters_mem hu 0))
  exact RationalInterval.mem_of_included (by decide +kernel) h

theorem source_field_mem (u : ℝ) (hu : u ∈ Icc (-1 : ℝ) 1) :
    ∀ i, field (source u) i ∈ initialFieldField i := by
  have ha := parameter_mem u hu
  have hs : ∀ i, start (parameter u) i ∈ scaledSourceBox i := by
    intro i
    change ((scaledSourceBox i).lo : ℝ) ≤ start (parameter u) i ∧
      start (parameter u) i ≤ ((scaledSourceBox i).hi : ℝ)
    fin_cases i
    · norm_num [start,scaledSourceBox,RationalInterval.Mem]
    · exact ha
    · have h := RationalInterval.add_mem (RationalInterval.mem_point (1/2)) (RationalInterval.neg_mem ha)
      have hv : ((1/2 : ℚ) : ℝ)+ -parameter u=start (parameter u) 2 := by
        norm_num [start,Matrix.cons_val_two,Matrix.vecHead,Matrix.vecTail,Function.comp_apply] <;> ring
      rw [hv] at h
      exact RationalInterval.mem_of_included (by decide +kernel) h
  apply initialField_field_mem
  intro i
  exact RationalInterval.mem_of_included (by fin_cases i <;> decide +kernel)
    (RationalInterval.mul_mem TrigInterval.pi_mem (hs i))

def transverseTraceBox : RationalInterval := (RationalInterval.point (-2)).add
  ((((Column0.paddedBox 1).add (Column0.paddedBox 2).neg).mul
    (((tightField 0).mul ((Column1.paddedBox 1).add (Column1.paddedBox 2))).add
      (((RationalInterval.point 2).mul (tightField 1)).mul (Column1.paddedBox 0)).neg)).dividePositive
    (initialFieldField 0))

theorem physical_trace_identity (a t : ℝ)
    (hx : scaledFlow t (start a) 0 = -3/4)
    (hyz : scaledFlow t (start a) 1+scaledFlow t (start a) 2=5/2)
    (hf : field (physicalStart a) 0 ≠ 0) :
    (scaledSpatialMatrix (2*t) (start a)).trace-1 = -2+
      ((flowDerivative t (physicalStart a) plusDirection) 1-
        (flowDerivative t (physicalStart a) plusDirection) 2)*
      (field (coverFlow t (physicalStart a)) 0*
        ((flowDerivative t (physicalStart a) minusDirection) 1+
          (flowDerivative t (physicalStart a) minusDirection) 2)-
        2*field (coverFlow t (physicalStart a)) 1*
          (flowDerivative t (physicalStart a) minusDirection) 0)/
      field (physicalStart a) 0 := by
  have hs : scaledField (start a) 0 ≠ 0 := by
    change Real.pi⁻¹*field (physicalStart a) 0 ≠ 0
    exact mul_ne_zero (inv_ne_zero Real.pi_ne_zero) hf
  rw [actual_two_column_trace a t hx hyz hs]
  simp only [scaledField,Pi.smul_apply,smul_eq_mul,pi_smul_scaledFlow,
    scaledSpatialDerivative,physicalStart]
  have hf' : field (Real.pi • start a) 0 ≠ 0 := hf
  field_simp [Real.pi_ne_zero,hf']
  <;> ring

theorem actual_trace_mem (u : ℝ) (hu : u ∈ Icc (-1 : ℝ) 1) (t : ℝ)
    (ht : t ∈ Icc ((centerTime : ℝ)-delta) ((centerTime : ℝ)+delta))
    (he : event (coverFlow t (source u))=level)
    (hx : scaledFlow t (start (parameter u)) 0 = -3/4)
    (hyz : scaledFlow t (start (parameter u)) 1+scaledFlow t (start (parameter u)) 2=5/2) :
    (scaledSpatialMatrix (2*t) (start (parameter u))).trace-1 ∈ transverseTraceBox := by
  have hdt := event_tight u hu t ht he
  have hU := Column0.padded_mem u hu t hdt
  have hV := Column1.padded_mem u hu t hdt
  have hG := tight_field_mem (tight_window_mem u hu t hdt)
  have hF := source_field_mem u hu
  have hf : field (source u) 0 ≠ 0 := by
    have hg : (0 : ℝ)<(initialFieldField 0).lo := by
      exact_mod_cast (show 0<(initialFieldField 0).lo by decide +kernel)
    exact ne_of_gt (lt_of_lt_of_le hg (hF 0).1)
  rw [physical_trace_identity (parameter u) t hx hyz hf]
  have h := RationalInterval.add_mem (RationalInterval.mem_point (-2))
    (RationalInterval.dividePositive_mem (by decide +kernel : 0<(initialFieldField 0).lo)
      (RationalInterval.mul_mem (RationalInterval.add_mem (hU 1) (RationalInterval.neg_mem (hU 2)))
        (RationalInterval.add_mem (RationalInterval.mul_mem (hG 0) (RationalInterval.add_mem (hV 1) (hV 2)))
          (RationalInterval.neg_mem (RationalInterval.mul_mem
            (RationalInterval.mul_mem (RationalInterval.mem_point 2) (hG 1)) (hV 0))))) (hF 0))
  simpa only [transverseTraceBox,Rat.cast_neg,Rat.cast_ofNat,sub_eq_add_neg,source] using! h

theorem actual_multipliers (u : ℝ) (hu : u ∈ Icc (-1 : ℝ) 1) (t : ℝ)
    (ht : t ∈ Icc ((centerTime : ℝ)-delta) ((centerTime : ℝ)+delta))
    (he : event (coverFlow t (source u))=level)
    (hx : scaledFlow t (start (parameter u)) 0 = -3/4)
    (hyz : scaledFlow t (start (parameter u)) 1+scaledFlow t (start (parameter u)) 2=5/2) :
    ∃ v w : ℝ,
      v ∈ Icc HyperbolicFloquetIntervals.unstableLower HyperbolicFloquetIntervals.unstableUpper ∧
      w ∈ Icc HyperbolicFloquetIntervals.stableLower HyperbolicFloquetIntervals.stableUpper ∧
      1<v ∧ 0<w ∧ w<1 ∧ w=v⁻¹ ∧
      ∀ z : ℂ, Module.End.HasEigenvalue
        (((scaledSpatialMatrix (2*t) (start (parameter u))).map Complex.ofReal).toLin') z ↔
        z=1 ∨ z=(v : ℂ) ∨ z=(w : ℂ) := by
  have htr := actual_trace_mem u hu t ht he hx hyz
  have hf0 : scaledField (start (parameter u)) 0 ≠ 0 := by
    change Real.pi⁻¹*field (source u) 0 ≠ 0
    apply mul_ne_zero (inv_ne_zero Real.pi_ne_zero)
    have h := source_field_mem u hu 0
    have hg : (0 : ℝ)<(initialFieldField 0).lo := by
      exact_mod_cast (show 0<(initialFieldField 0).lo by decide +kernel)
    exact ne_of_gt (hg.trans_le h.1)
  have hf : scaledField (start (parameter u)) ≠ 0 := by
    intro h; apply hf0; exact congrFun h 0
  have hv : scaledSpatialMatrix (2*t) (start (parameter u)) *ᵥ
      scaledField (start (parameter u))=scaledField (start (parameter u)) := by
    rw [scaledSpatialMatrix,LinearMap.toMatrix'_mulVec]
    have h := scaledSpatialDerivative_velocity (2*t) (start (parameter u))
    rw [closes_of_half_hit (parameter u) t hx hyz,scaledField_deck] at h
    exact h
  apply HyperbolicFloquetIntervals.certified_multipliers _
    (scaledSpatialMatrix_det (2*t) (start (parameter u))) _ hf hv
  · apply le_trans _ htr.1
    change (95330365206/10000000000 : ℝ) ≤ (transverseTraceBox.lo : ℝ)
    have hg : (((95330365206/10000000000 : ℚ) : ℝ)) ≤ (transverseTraceBox.lo : ℝ) :=
      Rat.cast_le.mpr (by decide +kernel)
    simpa only [Rat.cast_div,Rat.cast_ofNat] using! hg
  · apply le_trans htr.2
    change (transverseTraceBox.hi : ℝ) ≤ (95330365364/10000000000 : ℝ)
    have hg : (transverseTraceBox.hi : ℝ) ≤ (((95330365364/10000000000 : ℚ) : ℝ)) :=
      Rat.cast_le.mpr (by decide +kernel)
    simpa only [Rat.cast_div,Rat.cast_ofNat] using! hg
end ABCFlow.HyperbolicHalf
