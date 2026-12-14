/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.CoreIIOriginalBoxTrace
import ABCFlow.LocalFieldAcceleration
import ABCFlow.DoubletonObservable
import ABCFlow.ScaledTrigInterval
set_option autoImplicit false
set_option maxRecDepth 65536
set_option maxHeartbeats 8000000
noncomputable section
namespace ABCFlow.KAMCoreIIOriginalBox
open KAM Set
def finalBox : JetChecker.Box := ![⟨(-34894873278973990706718846429857821794944267 : ℚ) / 30073883096733405493139102524372317057843200, (-1744739771513671975988469655896829307115373 : ℚ) / 1503694154836670274656955126218615852892160⟩, ⟨(-4168750481527591431066184963686883704652867 : ℚ) / 939808846772918921660596953886634908057600, (-13339997681624897296535076644672866976224887 : ℚ) / 3007388309673340549313910252437231705784320⟩, ⟨(124057887154151178378287092757835783706197017 : ℚ) / 15036941548366702746569551262186158528921600, (49623180181210304127569625185240795254196349 : ℚ) / 6014776619346681098627820504874463411568640⟩]
def delta : ℚ := (1 : ℚ) / 10000
def window : JetChecker.Box := fun i => (finalBox i).pad (2*delta)
def windowWinding : Fin 3 → ℤ := ![0, -1, 1]
def windowReflect : Fin 3 → Bool := ![false, true, true]
def sinBox : Fin 3 → ScaledInterval := ![⟨-16920773663059966615, -16907761437678350022⟩, ⟨17738080463005082388, 17752596597304956836⟩, ⟨17010942402107479345, 17024161385239868803⟩]
def cosBox : Fin 3 → ScaledInterval := ![⟨7356036957877274436, 7366721800919680464⟩, ⟨-5044627491975564719, -5032140575686877297⟩, ⟨-7124817224935491417, -7113901898324491491⟩]
def fieldBox : JetChecker.Box := ![⟨(5983157455065957313 : ℚ) / 9223372036854775808, (5996010404776495753 : ℚ) / 9223372036854775808⟩, ⟨(-1502849430499716127 : ℚ) / 1152921504606846976, (-24021663336002841513 : ℚ) / 18446744073709551616⟩, ⟨(3136764677610294603 : ℚ) / 2305843009213693952, (6279829599556159325 : ℚ) / 4611686018427387904⟩]

private theorem single_row_apply (i : Fin 3) (y : Space) : rationalRow (Pi.single i 1) y = y i := by
  rw [rationalRow_apply,Finset.sum_eq_single i]
  · simp only [Pi.single_eq_same,Rat.cast_one,one_mul]
  · intro j _ hj
    simp only [Pi.single_eq_of_ne hj,Rat.cast_zero,zero_mul]
  · simp

theorem final_box_mem (v : Plane) (hv : ∀ j, v j ∈ parameters j) :
    ∀ i, coverFlow (KAMCoreIIC0.Family.centerTime : ℝ) (coreIIStart v) i ∈ finalBox i := by
  intro i
  have h := DoubletonObservable.mem state199 (Pi.single i 1) 0 0
    (fun _ => 0) parameters (final_mem v hv) hv
  have hi : (DoubletonObservable.enclosure state199 (Pi.single i 1) 0 0
      (fun _ => 0) parameters).Included (finalBox i) := by
    fin_cases i <;> decide +kernel
  have hh := RationalInterval.mem_of_included hi h
  rw [single_row_apply] at hh
  simpa only [Rat.cast_zero,zero_mul,Finset.sum_const_zero,add_zero,mul_zero] using hh

theorem window_mem (v : Plane) (hv : ∀ j, v j ∈ parameters j) (t : ℝ)
    (ht : |t-(KAMCoreIIC0.Family.centerTime : ℝ)| ≤ (delta : ℝ)) :
    ∀ i, coverFlow t (coreIIStart v) i ∈ window i :=
  LocalEventAcceleration.local_position_mem (final_box_mem v hv) ht

theorem sin_included (i : Fin 3) :
    (TrigInterval.reducedSin 32 (window i) (windowWinding i) (windowReflect i)).Included
      ((sinBox i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedSin_included_iff 32 (window i) (windowWinding i)
    (windowReflect i) (sinBox i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel
theorem cos_included (i : Fin 3) :
    (TrigInterval.reducedCos 32 (window i) (windowWinding i) (windowReflect i)).Included
      ((cosBox i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedCos_included_iff 32 (window i) (windowWinding i)
    (windowReflect i) (cosBox i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel

theorem field_mem (v : Plane) (hv : ∀ j, v j ∈ parameters j) (t : ℝ)
    (ht : |t-(KAMCoreIIC0.Family.centerTime : ℝ)| ≤ (delta : ℝ)) :
    ∀ i, field (coverFlow t (coreIIStart v)) i ∈ fieldBox i := by
  have hs (j : Fin 3) := RationalInterval.mem_of_included (sin_included j)
    (TrigInterval.reducedSin_mem 32 (window_mem v hv t ht j) (windowWinding j) (windowReflect j))
  have hc (j : Fin 3) := RationalInterval.mem_of_included (cos_included j)
    (TrigInterval.reducedCos_mem 32 (window_mem v hv t ht j) (windowWinding j) (windowReflect j))
  intro i
  fin_cases i
  · exact RationalInterval.mem_of_included (by decide +kernel) (RationalInterval.add_mem (hs 2) (hc 1))
  · exact RationalInterval.mem_of_included (by decide +kernel) (RationalInterval.add_mem (hs 0) (hc 2))
  · exact RationalInterval.mem_of_included (by decide +kernel) (RationalInterval.add_mem (hs 1) (hc 0))

theorem original_field_mem (m : Plane) (hm : ∀ j, m j ∈ sourceBox j) (t : ℝ)
    (ht : |t-(KAMCoreIIC0.Family.centerTime : ℝ)| ≤ (delta : ℝ)) :
    ∀ i, field (coverFlow t (Real.pi • chart .ii m)) i ∈ fieldBox i := by
  obtain ⟨v,hv,rfl⟩ := source_preimage m hm
  exact field_mem v hv t ht

end ABCFlow.KAMCoreIIOriginalBox
