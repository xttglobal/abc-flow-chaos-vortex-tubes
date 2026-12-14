/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMCoreIIC0.Family.Window
import ABCFlow.KAMCoreIIFrameTrace
set_option autoImplicit false
set_option maxHeartbeats 32000000
set_option maxRecDepth 65536
noncomputable section
namespace ABCFlow.KAMCoreIIPrecise
open KAM
def sourceBox : JetChecker.Box := ![⟨(2307140821755174732577428341059802897 : ℚ) / 450359962737049600000000000000000000, (4614281643564142327858431708430937249 : ℚ) / 900719925474099200000000000000000000⟩, ⟨(416007176428816325483230181310373159 : ℚ) / 225179981368524800000000000000000000, (832014352864921145925437066873610651 : ℚ) / 450359962737049600000000000000000000⟩, ⟨(885868965843997059748332395052867223 : ℚ) / 450359962737049600000000000000000000, (1771737931727209992278535078136738863 : ℚ) / 900719925474099200000000000000000000⟩]
def sourceWinding : Fin 3 → ℤ := ![1, 0, 0]
def sourceReflect : Fin 3 → Bool := ![false, true, true]
def sinBox : Fin 3 → ScaledInterval := ![⟨-16914267893993592508, -16914267892063291631⟩, ⟨17745338887075393464, 17745338887660827563⟩, ⟨17017552240476359497, 17017552241900207342⟩]
def cosBox : Fin 3 → ScaledInterval := ![⟨7361379527788085262, 7361379529373130194⟩, ⟨-5038384135408581863, -5038384134904985902⟩, ⟨-7119359707708020955, -7119359706532305386⟩]
def fieldBox : JetChecker.Box := ![⟨(23396812705210503 : ℚ) / 36028797018963968, (11698406354487521 : ℚ) / 18014398509481984⟩, ⟨(-5867584863696683 : ℚ) / 4503599627370496, (-93881357807014049 : ℚ) / 72057594037927936⟩, ⟨(98073118808060463 : ℚ) / 72057594037927936, (49036559408269449 : ℚ) / 36028797018963968⟩]
def eventRow : RationalVector := ![-1,-1,1]
def speedBox : RationalInterval := rationalRowBox eventRow fieldBox

theorem source_mem (m : Plane) (hm : m ∈ recordedFixedBox .ii) (i : Fin 3) :
    (Real.pi • chart .ii m) i ∈ sourceBox i := by
  have hc : sectionC ∈ RationalInterval.point (1793108191637563/1125899906842624) := by
    simpa [sectionC] using RationalInterval.mem_point (1793108191637563/1125899906842624)
  fin_cases i
  · have h := RationalInterval.mul_mem TrigInterval.pi_mem
      (RationalInterval.add_mem hc (RationalInterval.add_mem hm.1 hm.2))
    have h' := RationalInterval.mem_of_included (J := sourceBox 0) (by decide +kernel) h
    simpa [chart_ii,Pi.smul_apply,smul_eq_mul,add_assoc] using h'
  · have h := RationalInterval.mul_mem TrigInterval.pi_mem (RationalInterval.neg_mem hm.1)
    have h' := RationalInterval.mem_of_included (J := sourceBox 1) (by decide +kernel) h
    simpa [chart_ii,Pi.smul_apply,smul_eq_mul] using h'
  · have h := RationalInterval.mul_mem TrigInterval.pi_mem hm.2
    have h' := RationalInterval.mem_of_included (J := sourceBox 2) (by decide +kernel) h
    simpa [chart_ii,Pi.smul_apply,smul_eq_mul,Fin.ext_iff,Matrix.cons_val_two] using h'

theorem sin_included (i : Fin 3) :
    (TrigInterval.reducedSin 32 (sourceBox i) (sourceWinding i) (sourceReflect i)).Included
      ((sinBox i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedSin_included_iff 32 (sourceBox i) (sourceWinding i) (sourceReflect i)
    (sinBox i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel
theorem cos_included (i : Fin 3) :
    (TrigInterval.reducedCos 32 (sourceBox i) (sourceWinding i) (sourceReflect i)).Included
      ((cosBox i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedCos_included_iff 32 (sourceBox i) (sourceWinding i) (sourceReflect i)
    (cosBox i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel
theorem field_mem (m : Plane) (hm : m ∈ recordedFixedBox .ii) :
    ∀ i, field (Real.pi • chart .ii m) i ∈ fieldBox i := by
  have hs (j : Fin 3) := RationalInterval.mem_of_included (sin_included j)
    (TrigInterval.reducedSin_mem 32 (source_mem m hm j) (sourceWinding j) (sourceReflect j))
  have hc (j : Fin 3) := RationalInterval.mem_of_included (cos_included j)
    (TrigInterval.reducedCos_mem 32 (source_mem m hm j) (sourceWinding j) (sourceReflect j))
  intro i
  fin_cases i
  · exact RationalInterval.mem_of_included (by decide +kernel) (RationalInterval.add_mem (hs 2) (hc 1))
  · exact RationalInterval.mem_of_included (by decide +kernel) (RationalInterval.add_mem (hs 0) (hc 2))
  · exact RationalInterval.mem_of_included (by decide +kernel) (RationalInterval.add_mem (hs 1) (hc 0))

theorem event_eq : coreIIEvent = rationalRow eventRow := KAMCoreIIC0.Family.event_eq
theorem speed_mem (m : Plane) (hm : m ∈ recordedFixedBox .ii) :
    coreIIEvent (field (Real.pi • chart .ii m)) ∈ speedBox := by
  rw [event_eq]
  exact rationalRowBox_mem eventRow (field_mem m hm)
def quotientY : RationalInterval := (fieldBox 1).dividePositive speedBox
def quotientZ : RationalInterval := (fieldBox 2).dividePositive speedBox
def coefficientBoxA : JetChecker.Box := ![quotientY.neg,(RationalInterval.point (-1)).add quotientY.neg,quotientY]
def coefficientBoxB : JetChecker.Box := ![quotientZ,quotientZ,(RationalInterval.point 1).add quotientZ.neg]
theorem coefficient_mem (m : Plane) (hm : m ∈ recordedFixedBox .ii) :
    (∀ i, KAMCoreIIFrameTrace.coefficientA (field (Real.pi • chart .ii m)) i ∈ coefficientBoxA i) ∧
    (∀ i, KAMCoreIIFrameTrace.coefficientB (field (Real.pi • chart .ii m)) i ∈ coefficientBoxB i) := by
  have hY := RationalInterval.dividePositive_mem (by decide +kernel : 0 < speedBox.lo)
    (field_mem m hm 1) (speed_mem m hm)
  have hZ := RationalInterval.dividePositive_mem (by decide +kernel : 0 < speedBox.lo)
    (field_mem m hm 2) (speed_mem m hm)
  constructor
  · intro i
    fin_cases i
    · change -field (Real.pi • chart .ii m) 1 / coreIIEvent (field (Real.pi • chart .ii m)) ∈ quotientY.neg
      rw [neg_div]
      exact RationalInterval.neg_mem hY
    · simpa [KAMCoreIIFrameTrace.coefficientA,coefficientBoxA,quotientY,sub_eq_add_neg] using
        RationalInterval.add_mem (RationalInterval.mem_point (-1)) (RationalInterval.neg_mem hY)
    · simpa [KAMCoreIIFrameTrace.coefficientA,coefficientBoxA,quotientY,Fin.ext_iff,Matrix.cons_val_two] using hY
  · intro i
    fin_cases i
    · exact hZ
    · exact hZ
    · simpa [KAMCoreIIFrameTrace.coefficientB,coefficientBoxB,quotientZ,sub_eq_add_neg,Fin.ext_iff,Matrix.cons_val_two] using
        RationalInterval.add_mem (RationalInterval.mem_point 1) (RationalInterval.neg_mem hZ)
end ABCFlow.KAMCoreIIPrecise
