/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.CoreIOriginalBoxTrace
import ABCFlow.LocalFieldAcceleration
import ABCFlow.DoubletonObservable
import ABCFlow.ScaledTrigInterval
set_option autoImplicit false
set_option maxRecDepth 65536
set_option maxHeartbeats 8000000
noncomputable section
namespace ABCFlow.KAMCoreIOriginalBox
open KAM Set
def finalBox : JetChecker.Box := ![⟨(6082473268525199227481850669386465 : ℚ) / 1298074214633706907132624082305024, (6151587981005817413020082606748959 : ℚ) / 1298074214633706907132624082305024⟩, ⟨(-22871382015242796901832211285049 : ℚ) / 324518553658426726783156020576256, (22871382014537689700273042736185 : ℚ) / 324518553658426726783156020576256⟩, ⟨(1522741760137864400008984912355119 : ℚ) / 1298074214633706907132624082305024, (1669361089011357899536348952764625 : ℚ) / 1298074214633706907132624082305024⟩]
def window : JetChecker.Box := fun i => (finalBox i).pad (2*delta)
def windowWinding : Fin 3 → ℤ := ![1, 0, 0]
def windowReflect : Fin 3 → Bool := ![false, false, false]
def sinBox : Fin 3 → ScaledInterval := ![⟨-21491781297917551792, -15319861376971579579⟩, ⟨-2042105509786548272, 2042105509746549052⟩, ⟨13993967831584637048, 20610550921295766205⟩]
def cosBox : Fin 3 → ScaledInterval := ![⟨-2830295385463555497, 2830295385580312903⟩, ⟨18334054917009310056, 18559433230407581412⟩, ⟨3357587141395189556, 8931725612641695944⟩]
def fieldBox : JetChecker.Box := ![⟨(1010250710893560847 : ℚ) / 576460752303423488, (39169984151703347617 : ℚ) / 18446744073709551616⟩, ⟨(-4533548539130590559 : ℚ) / 4611686018427387904, (-6388135764329883635 : ℚ) / 18446744073709551616⟩, ⟨(-4872400895250103769 : ℚ) / 18446744073709551616, (4872400895326861955 : ℚ) / 18446744073709551616⟩]
private theorem single_row_apply (i : Fin 3) (y : Space) : rationalRow (Pi.single i 1) y = y i := by
  rw [rationalRow_apply,Finset.sum_eq_single i]
  · simp only [Pi.single_eq_same,Rat.cast_one,one_mul]
  · intro j _ hj
    simp only [Pi.single_eq_of_ne hj,Rat.cast_zero,zero_mul]
  · simp

theorem final_box_mem (v : Plane) (hv : ∀ j, v j ∈ state0.parameters j) :
    ∀ i, coverFlow (centerTime : ℝ) (start v) i ∈ finalBox i := by
  intro i
  have h := DoubletonObservable.mem state104 (Pi.single i 1) 0 0
    (fun _ => 0) state0.parameters (final_mem v hv) hv
  have hi : (DoubletonObservable.enclosure state104 (Pi.single i 1) 0 0
      (fun _ => 0) state0.parameters).Included (finalBox i) := by
    fin_cases i <;> decide +kernel
  have hh := RationalInterval.mem_of_included hi h
  rw [single_row_apply] at hh
  simpa only [Rat.cast_zero,zero_mul,Finset.sum_const_zero,add_zero,mul_zero] using hh

theorem window_mem (v : Plane) (hv : ∀ j, v j ∈ state0.parameters j) (t : ℝ)
    (ht : |t-(centerTime : ℝ)| ≤ (delta : ℝ)) :
    ∀ i, coverFlow t (start v) i ∈ window i :=
  LocalEventAcceleration.local_position_mem (final_box_mem v hv) ht

theorem sin_included (i : Fin 3) :
    (TrigInterval.reducedSin 24 (window i) (windowWinding i) (windowReflect i)).Included
      ((sinBox i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedSin_included_iff 24 (window i) (windowWinding i)
    (windowReflect i) (sinBox i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel
theorem cos_included (i : Fin 3) :
    (TrigInterval.reducedCos 24 (window i) (windowWinding i) (windowReflect i)).Included
      ((cosBox i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedCos_included_iff 24 (window i) (windowWinding i)
    (windowReflect i) (cosBox i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel

theorem field_mem (v : Plane) (hv : ∀ j, v j ∈ state0.parameters j) (t : ℝ)
    (ht : |t-(centerTime : ℝ)| ≤ (delta : ℝ)) :
    ∀ i, field (coverFlow t (start v)) i ∈ fieldBox i := by
  have hs (j : Fin 3) := RationalInterval.mem_of_included (sin_included j)
    (TrigInterval.reducedSin_mem 24 (window_mem v hv t ht j) (windowWinding j) (windowReflect j))
  have hc (j : Fin 3) := RationalInterval.mem_of_included (cos_included j)
    (TrigInterval.reducedCos_mem 24 (window_mem v hv t ht j) (windowWinding j) (windowReflect j))
  intro i
  fin_cases i
  · exact RationalInterval.mem_of_included (by decide +kernel) (RationalInterval.add_mem (hs 2) (hc 1))
  · exact RationalInterval.mem_of_included (by decide +kernel) (RationalInterval.add_mem (hs 0) (hc 2))
  · exact RationalInterval.mem_of_included (by decide +kernel) (RationalInterval.add_mem (hs 1) (hc 0))

theorem original_field_mem (m : Plane) (hm : ∀ j, m j ∈ sourceBox j) (t : ℝ)
    (ht : |t-(centerTime : ℝ)| ≤ (delta : ℝ)) :
    ∀ i, field (coverFlow t (Real.pi • chart .i m)) i ∈ fieldBox i := by
  obtain ⟨v,hv,rfl⟩ := source_preimage m hm
  exact field_mem v hv t ht
namespace Small
def finalBox : JetChecker.Box := ![⟨(30518985270805214527882709703332007 : ℚ) / 6490371073168534535663120411525120, (30651320976849868674626956677345113 : ℚ) / 6490371073168534535663120411525120⟩, ⟨(-105607285569725817452542895948997 : ℚ) / 3245185536584267267831560205762560, (105607285562674745436951210460357 : ℚ) / 3245185536584267267831560205762560⟩, ⟨(7800449431188114991289272825924637 : ℚ) / 6490371073168534535663120411525120, (8160064814557996506437396499674083 : ℚ) / 6490371073168534535663120411525120⟩]
def window : JetChecker.Box := fun i => (finalBox i).pad (2*delta)
def windowWinding : Fin 3 → ℤ := ![1, 0, 0]
def windowReflect : Fin 3 → Bool := ![false, false, false]
def sinBox : Fin 3 → ScaledInterval := ![⟨-20747810168412755421, -16099210885616862524⟩, ⟨-1339351671204832100, 1339351671164786541⟩, ⟨15023435130639085395, 19663102225208014841⟩]
def cosBox : Fin 3 → ScaledInterval := ![⟨-2131736844839129043, 2131736844955998659⟩, ⟨18398185235055172156, 18495302912362477931⟩, ⟨4204877171850757017, 8113563346415562163⟩]
def fieldBox : JetChecker.Box := ![⟨(33421620365694257551 : ℚ) / 18446744073709551616, (9539601284392623193 : ℚ) / 4611686018427387904⟩, ⟨(-4135733249140499601 : ℚ) / 4611686018427387904, (-7985647539201300361 : ℚ) / 18446744073709551616⟩, ⟨(-3471088516043961143 : ℚ) / 18446744073709551616, (216943032257549075 : ℚ) / 1152921504606846976⟩]
private theorem single_row_apply (i : Fin 3) (y : Space) : rationalRow (Pi.single i 1) y = y i := by
  rw [rationalRow_apply,Finset.sum_eq_single i]
  · simp only [Pi.single_eq_same,Rat.cast_one,one_mul]
  · intro j _ hj
    simp only [Pi.single_eq_of_ne hj,Rat.cast_zero,zero_mul]
  · simp

theorem final_box_mem (v : Plane) (hv : ∀ j, v j ∈ smallState0.parameters j) :
    ∀ i, coverFlow (centerTime : ℝ) (start v) i ∈ finalBox i := by
  intro i
  have h := DoubletonObservable.mem smallState104 (Pi.single i 1) 0 0
    (fun _ => 0) smallState0.parameters (small_final_mem v hv) hv
  have hi : (DoubletonObservable.enclosure smallState104 (Pi.single i 1) 0 0
      (fun _ => 0) smallState0.parameters).Included (finalBox i) := by
    fin_cases i <;> decide +kernel
  have hh := RationalInterval.mem_of_included hi h
  rw [single_row_apply] at hh
  simpa only [Rat.cast_zero,zero_mul,Finset.sum_const_zero,add_zero,mul_zero] using hh

theorem window_mem (v : Plane) (hv : ∀ j, v j ∈ smallState0.parameters j) (t : ℝ)
    (ht : |t-(centerTime : ℝ)| ≤ (delta : ℝ)) :
    ∀ i, coverFlow t (start v) i ∈ window i :=
  LocalEventAcceleration.local_position_mem (final_box_mem v hv) ht

theorem sin_included (i : Fin 3) :
    (TrigInterval.reducedSin 24 (window i) (windowWinding i) (windowReflect i)).Included
      ((sinBox i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedSin_included_iff 24 (window i) (windowWinding i)
    (windowReflect i) (sinBox i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel
theorem cos_included (i : Fin 3) :
    (TrigInterval.reducedCos 24 (window i) (windowWinding i) (windowReflect i)).Included
      ((cosBox i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedCos_included_iff 24 (window i) (windowWinding i)
    (windowReflect i) (cosBox i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel

theorem field_mem (v : Plane) (hv : ∀ j, v j ∈ smallState0.parameters j) (t : ℝ)
    (ht : |t-(centerTime : ℝ)| ≤ (delta : ℝ)) :
    ∀ i, field (coverFlow t (start v)) i ∈ fieldBox i := by
  have hs (j : Fin 3) := RationalInterval.mem_of_included (sin_included j)
    (TrigInterval.reducedSin_mem 24 (window_mem v hv t ht j) (windowWinding j) (windowReflect j))
  have hc (j : Fin 3) := RationalInterval.mem_of_included (cos_included j)
    (TrigInterval.reducedCos_mem 24 (window_mem v hv t ht j) (windowWinding j) (windowReflect j))
  intro i
  fin_cases i
  · exact RationalInterval.mem_of_included (by decide +kernel) (RationalInterval.add_mem (hs 2) (hc 1))
  · exact RationalInterval.mem_of_included (by decide +kernel) (RationalInterval.add_mem (hs 0) (hc 2))
  · exact RationalInterval.mem_of_included (by decide +kernel) (RationalInterval.add_mem (hs 1) (hc 0))

theorem original_field_mem (m : Plane) (hm : ∀ j, m j ∈ smallSourceBox j) (t : ℝ)
    (ht : |t-(centerTime : ℝ)| ≤ (delta : ℝ)) :
    ∀ i, field (coverFlow t (Real.pi • chart .i m)) i ∈ fieldBox i := by
  obtain ⟨v,hv,rfl⟩ := small_source_preimage m hm
  exact field_mem v hv t ht
end Small
end ABCFlow.KAMCoreIOriginalBox
