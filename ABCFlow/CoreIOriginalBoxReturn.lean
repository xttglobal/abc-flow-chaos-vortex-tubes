/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.CoreIOriginalBoxUniqueness
import ABCFlow.CoreIOriginalBoxLocalization
import ABCFlow.KAMCoreIExistence
import ABCFlow.FunctionalCenteredShooting

/-! The actual target-crossing return has exactly one fixed point on the
literal original core-I producer rectangle. -/
set_option autoImplicit false
set_option maxRecDepth 65536
set_option maxHeartbeats 8000000
noncomputable section
namespace ABCFlow.KAMCoreIOriginalBox
open KAM Set

def event : Space →L[ℝ] ℝ := ContinuousLinearMap.proj 0
def residualBox : RationalInterval := (finalBox 0).add
  (TrigInterval.piBounds.mul (RationalInterval.point (-3/2)))

theorem common_crossing (m : Plane) (hm : ∀ j, m j ∈ sourceBox j) :
    ∃! t, t ∈ Icc ((centerTime : ℝ)-delta) ((centerTime : ℝ)+delta) ∧
      event (coverFlow t (Real.pi • chart .i m))=3*Real.pi/2 := by
  obtain ⟨v,hv,rfl⟩ := source_preimage m hm
  have hr : event (coverFlow (centerTime : ℝ) (start v))-3*Real.pi/2 ∈ residualBox := by
    have h := RationalInterval.add_mem (final_box_mem v hv 0)
      (RationalInterval.mul_mem TrigInterval.pi_mem (RationalInterval.mem_point (-3/2)))
    convert! h using 1 <;> norm_num only [event,ContinuousLinearMap.proj_apply,
      Rat.cast_neg,Rat.cast_div,Rat.cast_ofNat] <;> ring
  apply coverFlow_functional_centered_crossing (start v) event
    (centerTime : ℝ) (delta : ℝ) (3*Real.pi/2) ((fieldBox 0).lo : ℝ)
  · exact_mod_cast (show 0 ≤ delta by decide +kernel)
  · exact_mod_cast (show 0 < (fieldBox 0).lo by decide +kernel)
  · have h := TrigInterval.abs_le_magnitude hr
    have hg : TrigInterval.magnitude residualBox ≤ (fieldBox 0).lo*delta := by decide +kernel
    exact h.trans (by exact_mod_cast hg)
  · intro t ht
    exact (field_mem v hv t (abs_le.mpr ⟨by linarith [ht.1],by linarith [ht.2]⟩) 0).1

def hit (m : Plane) : ℝ := by
  classical
  exact if hm : ∀ j, m j ∈ sourceBox j then (common_crossing m hm).choose else 0
theorem hit_spec (m : Plane) (hm : ∀ j, m j ∈ sourceBox j) :
    hit m ∈ Icc ((centerTime : ℝ)-delta) ((centerTime : ℝ)+delta) ∧
      event (coverFlow (hit m) (Real.pi • chart .i m))=3*Real.pi/2 := by
  classical
  rw [hit,dif_pos hm]
  exact (common_crossing m hm).choose_spec.1

def targetReturn (m : Plane) : Plane :=
  let y := coverFlow (hit m) (Real.pi • chart .i m)
  ![y 1/Real.pi,y 2/Real.pi]

private theorem core_deck : deck (winding .i) = ![2*Real.pi,0,0] := by
  ext i
  fin_cases i <;> norm_num [ABCFlow.deck,winding]

private theorem closed_event (m : Plane) :
    event (Real.pi • chart .i m+deck (winding .i))=3*Real.pi/2 := by
  rw [core_deck]
  simp [event,chart_i,Pi.smul_apply,smul_eq_mul]
  ring

theorem actual_target_equation (m : Plane) (hm : ∀ j, m j ∈ sourceBox j) :
    coverFlow (hit m) (Real.pi • chart .i m) =
      Real.pi • chart .i (targetReturn m)+deck (winding .i) := by
  let y := coverFlow (hit m) (Real.pi • chart .i m)
  have he := (hit_spec m hm).2
  change y 0=3*Real.pi/2 at he
  change y=Real.pi • chart .i ![y 1/Real.pi,y 2/Real.pi]+deck (winding .i)
  rw [core_deck]
  ext i
  fin_cases i <;> simp [chart_i,Pi.smul_apply,smul_eq_mul] <;> field_simp
  all_goals nlinarith [Real.pi_ne_zero]

theorem return_fixed_iff (m : Plane) (hm : ∀ j, m j ∈ sourceBox j) :
    targetReturn m=m ↔ coverFlow (hit m) (Real.pi • chart .i m)=
      Real.pi • chart .i m+deck (winding .i) := by
  constructor
  · intro hp
    rw [actual_target_equation m hm,hp]
  · intro hc
    unfold targetReturn
    rw [hc,core_deck]
    ext j
    fin_cases j <;> simp [chart_i,Pi.smul_apply,smul_eq_mul,Real.pi_ne_zero]

theorem original_box_closing_unique (m n : Plane) (T U : ℝ)
    (hm : ∀ j, m j ∈ sourceBox j) (hn : ∀ j, n j ∈ sourceBox j)
    (hT : |T-(centerTime : ℝ)| ≤ (delta : ℝ))
    (hU : |U-(centerTime : ℝ)| ≤ (delta : ℝ))
    (hcT : coverFlow T (Real.pi • chart .i m)=Real.pi • chart .i m+deck (winding .i))
    (hcU : coverFlow U (Real.pi • chart .i n)=Real.pi • chart .i n+deck (winding .i)) :
    m=n ∧ T=U := by
  exact small_box_closing_unique m n T U
    (original_closing_in_small_box m hm T hT hcT)
    (original_closing_in_small_box n hn U hU hcU) hT hU hcT hcU

theorem small_box_subset (m : Plane) (hm : m ∈ recordedFixedBox .i) :
    ∀ j, m j ∈ sourceBox j := by
  intro j
  fin_cases j
  · exact RationalInterval.mem_of_included
      (by decide +kernel : (recordedFixedA .i).Included (sourceBox 0)) hm.1
  · exact RationalInterval.mem_of_included
      (by decide +kernel : (recordedFixedB .i).Included (sourceBox 1)) hm.2

theorem original_box_exactly_one_fixed_point :
    ∃! m, (∀ j, m j ∈ sourceBox j) ∧ targetReturn m=m := by
  obtain ⟨m,hm,T,hT,hp,hc⟩ := KAMCoreIC0.core_i_exists
  have hB := small_box_subset m hm
  have htime : |T-(centerTime : ℝ)| ≤ (delta : ℝ) := by
    norm_num [centerTime,delta,KAMCoreIC0.periodBox,RationalInterval.Mem] at hT ⊢
    exact abs_le.mpr ⟨by linarith [hT.1],by linarith [hT.2]⟩
  have hclose : coverFlow T (Real.pi • chart .i m)=Real.pi • chart .i m+deck (winding .i) := by
    rw [← pi_smul_scaledFlow,hc,smul_add,pi_smul_scaledDeck]
  have hhit : hit m=T := by
    have hh : event (coverFlow T (Real.pi • chart .i m))=3*Real.pi/2 := by
      rw [hclose]
      exact closed_event m
    have hI : T ∈ Icc ((centerTime : ℝ)-delta) ((centerTime : ℝ)+delta) := by
      have h := abs_le.mp htime
      exact ⟨by linarith [h.1],by linarith [h.2]⟩
    have huniq := (common_crossing m hB).choose_spec.2
    have h₁ := huniq (hit m) (hit_spec m hB)
    have h₂ := huniq T ⟨hI,hh⟩
    exact h₁.trans h₂.symm
  have hfix : targetReturn m=m := (return_fixed_iff m hB).mpr (by rw [hhit]; exact hclose)
  refine ⟨m,⟨hB,hfix⟩,?_⟩
  rintro n ⟨hn,hfixn⟩
  have hN := (hit_spec n hn).1
  exact (original_box_closing_unique n m (hit n) T hn hB
    (abs_le.mpr ⟨by linarith [hN.1],by linarith [hN.2]⟩) htime
    ((return_fixed_iff n hn).mp hfixn) hclose).1

end ABCFlow.KAMCoreIOriginalBox
