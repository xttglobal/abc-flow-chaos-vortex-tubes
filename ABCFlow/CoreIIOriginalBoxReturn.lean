/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.CoreIIOriginalBoxUniqueness
import ABCFlow.FunctionalCenteredShooting

/-! The literal original core-II rectangle has exactly one fixed point
for its certified target-crossing branch. -/
set_option autoImplicit false
set_option maxRecDepth 65536
set_option maxHeartbeats 8000000
noncomputable section
namespace ABCFlow.KAMCoreIIOriginalBox
open KAM Set

def eventRow : RationalVector := ![-1,-1,1]
def speedBox : RationalInterval := rationalRowBox eventRow fieldBox
def residualBox : RationalInterval := (rationalRowBox eventRow finalBox).add
  (TrigInterval.piBounds.mul (RationalInterval.point (1793108191637563/1125899906842624-6)))

theorem event_eq : coreIIEvent = rationalRow eventRow := by
  ext y
  simp [coreIIEvent,normal,eventRow,rationalRow_apply,Fin.sum_univ_three]
  ring

theorem common_crossing (m : Plane) (hm : ∀ j, m j ∈ sourceBox j) :
    ∃! t, t ∈ Icc ((KAMCoreIIC0.Family.centerTime : ℝ)-delta)
        ((KAMCoreIIC0.Family.centerTime : ℝ)+delta) ∧
      coreIIEvent (coverFlow t (Real.pi • chart .ii m))=Real.pi*(6-sectionC) := by
  obtain ⟨v,hv,rfl⟩ := source_preimage m hm
  have hf (t : ℝ) (ht : t ∈ Icc ((KAMCoreIIC0.Family.centerTime : ℝ)-delta)
      ((KAMCoreIIC0.Family.centerTime : ℝ)+delta)) :
      coreIIEvent (field (coverFlow t (coreIIStart v))) ∈ speedBox := by
    rw [event_eq]
    exact rationalRowBox_mem eventRow (field_mem v hv t
      (abs_le.mpr ⟨by linarith [ht.1],by linarith [ht.2]⟩))
  have hr : coreIIEvent (coverFlow (KAMCoreIIC0.Family.centerTime : ℝ) (coreIIStart v))-
      Real.pi*(6-sectionC) ∈ residualBox := by
    have h := RationalInterval.add_mem (rationalRowBox_mem eventRow (final_box_mem v hv))
      (RationalInterval.mul_mem TrigInterval.pi_mem
        (RationalInterval.mem_point (1793108191637563/1125899906842624-6)))
    rw [event_eq]
    convert! h using 1 <;> norm_num only [sectionC,Rat.cast_sub,Rat.cast_div,Rat.cast_ofNat] <;> ring
  apply coverFlow_functional_centered_crossing (coreIIStart v) coreIIEvent
    (KAMCoreIIC0.Family.centerTime : ℝ) (delta : ℝ) (Real.pi*(6-sectionC)) (speedBox.lo : ℝ)
  · exact_mod_cast (show 0 ≤ delta by decide +kernel)
  · exact_mod_cast (show 0 < speedBox.lo by decide +kernel)
  · have h := TrigInterval.abs_le_magnitude hr
    have hg : TrigInterval.magnitude residualBox ≤ speedBox.lo*delta := by decide +kernel
    exact h.trans (by exact_mod_cast hg)
  · intro t ht
    exact (hf t ht).1

def hit (m : Plane) : ℝ := by
  classical
  exact if hm : ∀ j, m j ∈ sourceBox j then (common_crossing m hm).choose else 0
theorem hit_spec (m : Plane) (hm : ∀ j, m j ∈ sourceBox j) :
    hit m ∈ Icc ((KAMCoreIIC0.Family.centerTime : ℝ)-delta)
        ((KAMCoreIIC0.Family.centerTime : ℝ)+delta) ∧
      coreIIEvent (coverFlow (hit m) (Real.pi • chart .ii m))=Real.pi*(6-sectionC) := by
  classical
  rw [hit,dif_pos hm]
  exact (common_crossing m hm).choose_spec.1

def targetReturn (m : Plane) : Plane :=
  let y := coverFlow (hit m) (Real.pi • chart .ii m)
  ![-y 1/Real.pi-2,y 2/Real.pi-2]

private theorem core_deck : deck (winding .ii) = ![-2*Real.pi,-2*Real.pi,2*Real.pi] := by
  ext i
  fin_cases i <;> norm_num [ABCFlow.deck,winding]

private theorem closed_event (m : Plane) :
    coreIIEvent (Real.pi • chart .ii m+deck (winding .ii))=Real.pi*(6-sectionC) := by
  rw [core_deck]
  simp [coreIIEvent,normal,chart_ii,Pi.smul_apply,smul_eq_mul]
  ring

theorem return_fixed_iff (m : Plane) (hm : ∀ j, m j ∈ sourceBox j) :
    targetReturn m=m ↔ coverFlow (hit m) (Real.pi • chart .ii m)=
      Real.pi • chart .ii m+deck (winding .ii) := by
  let y := coverFlow (hit m) (Real.pi • chart .ii m)
  have he := (hit_spec m hm).2
  change coreIIEvent y=Real.pi*(6-sectionC) at he
  simp only [coreIIEvent,normal,ContinuousLinearMap.neg_apply,ContinuousLinearMap.add_apply,
    ContinuousLinearMap.sub_apply,ContinuousLinearMap.proj_apply] at he
  constructor
  · intro hp
    have h0 := congrFun hp 0
    have h1 := congrFun hp 1
    change -y 1/Real.pi-2=m 0 at h0
    change y 2/Real.pi-2=m 1 at h1
    have h0' : -y 1=(m 0+2)*Real.pi := (div_eq_iff Real.pi_ne_zero).mp (by linarith)
    have h1' : y 2=(m 1+2)*Real.pi := (div_eq_iff Real.pi_ne_zero).mp (by linarith)
    ext i
    change y i=_
    rw [core_deck]
    fin_cases i <;> simp [chart_ii,Pi.smul_apply,smul_eq_mul] <;> nlinarith
  · intro hc
    unfold targetReturn
    rw [hc,core_deck]
    ext j
    fin_cases j <;> simp [chart_ii,Pi.smul_apply,smul_eq_mul] <;>
      field_simp <;> ring

theorem small_box_subset (m : Plane) (hm : m ∈ recordedFixedBox .ii) :
    ∀ j, m j ∈ sourceBox j := by
  intro j
  fin_cases j
  · exact RationalInterval.mem_of_included
      (by decide +kernel : (recordedFixedA .ii).Included (sourceBox 0)) hm.1
  · exact RationalInterval.mem_of_included
      (by decide +kernel : (recordedFixedB .ii).Included (sourceBox 1)) hm.2

theorem original_box_exactly_one_fixed_point :
    ∃! m, (∀ j, m j ∈ sourceBox j) ∧ targetReturn m=m := by
  obtain ⟨m,hm,T,hT,hp,hc⟩ := KAMCoreIIC0.core_ii_exists
  have hB := small_box_subset m hm
  have htime : |T-(KAMCoreIIC0.Family.centerTime : ℝ)| ≤ (delta : ℝ) := by
    norm_num [KAMCoreIIC0.Family.centerTime,delta] at hT ⊢
    exact abs_le.mpr ⟨by linarith [hT.1],by linarith [hT.2]⟩
  have hclose : coverFlow T (Real.pi • chart .ii m)=Real.pi • chart .ii m+deck (winding .ii) := by
    rw [← pi_smul_scaledFlow,hc,smul_add,pi_smul_scaledDeck]
  have hhit : hit m=T := by
    have hh : coreIIEvent (coverFlow T (Real.pi • chart .ii m))=Real.pi*(6-sectionC) := by
      rw [hclose]
      exact closed_event m
    have hI : T ∈ Icc ((KAMCoreIIC0.Family.centerTime : ℝ)-delta)
        ((KAMCoreIIC0.Family.centerTime : ℝ)+delta) := by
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

end ABCFlow.KAMCoreIIOriginalBox
