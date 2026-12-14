/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.RotationRoofCoordinates
import ABCFlow.RotationRoofThreshold
import Mathlib.Analysis.Normed.Group.Bounded

/-! Every corrected coordinate is realized by a half-open representative
of the original actual roof strip, via one bounded integer threshold. -/
set_option autoImplicit false
noncomputable section
open Set
namespace ABCFlow.RotationRoofData
variable {D : CompactReturnData Circle} {ω : ℝ} (Q : RotationRoofData D ω)

theorem transfer_bounded : ∃ B : ℝ, ∀ w : Circle, |Q.transfer w| ≤ B := by
  obtain ⟨B,hB⟩ := isCompact_univ.exists_bound_of_continuousOn Q.transfer_continuous.continuousOn
  exact ⟨B,fun w => by simpa only [Real.norm_eq_abs] using hB w (mem_univ w)⟩

theorem coordinates_halfOpen_surjective (y : Circle × AddCircle (1 : ℝ)) :
    ∃ p : D.closedStrip, p.val.2 < D.roof p.val.1 ∧ Q.coordinates p=y := by
  rcases y with ⟨z,a⟩
  let u := AddCircle.equivIco (1 : ℝ) 0 a
  let w : ℤ → Circle := fun n => z*Circle.exp (-ω*((u : ℝ)+(n : ℝ)))
  let t : ℤ → ℝ := fun n => Q.mean*((u : ℝ)+(n : ℝ))-Q.transfer (w n)
  have hrot (n : ℤ) : w n*Circle.exp ω=w (n-1) := by
    dsimp [w]
    rw [mul_assoc,← Circle.exp_add]
    congr 2
    push_cast
    ring
  have hstep (n : ℤ) : t n-t (n-1)=D.roof (w n) := by
    rw [Q.roof_eq,hrot]
    dsimp [t]
    push_cast
    ring
  obtain ⟨B,hB⟩ := Q.transfer_bounded
  obtain ⟨n,hn,hprev⟩ := exists_integer_roof_threshold (a := (u : ℝ))
    Q.mean_pos (fun n => Q.transfer (w n)) (fun n => hB (w n))
  change 0 ≤ t n at hn
  change t (n-1) < 0 at hprev
  have htop : t n < D.roof (w n) := by linarith [hstep n]
  let p : D.closedStrip := ⟨(w n,t n),hn,htop.le⟩
  have hp : Q.height p=(u : ℝ)+(n : ℝ) := by
    change (Q.mean*((u : ℝ)+(n : ℝ))-Q.transfer (w n)+Q.transfer (w n))/Q.mean=_
    rw [sub_add_cancel,mul_div_cancel_left₀ _ Q.mean_pos.ne']
  refine ⟨p,htop,Prod.ext ?_ ?_⟩
  · change w n*Circle.exp (ω*Q.height p)=z
    rw [hp]
    dsimp [w]
    rw [mul_assoc,← Circle.exp_add]
    have hz : -ω*((u : ℝ)+(n : ℝ))+ω*((u : ℝ)+(n : ℝ))=0 := by ring
    rw [hz,Circle.exp_zero,mul_one]
  · change (Q.height p : AddCircle (1 : ℝ))=a
    have hnzero : ((n : ℝ) : AddCircle (1 : ℝ))=0 :=
      (AddCircle.coe_eq_zero_iff (1 : ℝ)).mpr ⟨n,by simp [zsmul_eq_mul]⟩
    rw [hp,AddCircle.coe_add,hnzero,add_zero]
    exact AddCircle.coe_equivIco

theorem coordinates_surjective : Function.Surjective Q.coordinates := by
  intro y
  obtain ⟨p,_,hp⟩ := Q.coordinates_halfOpen_surjective y
  exact ⟨p,hp⟩

end ABCFlow.RotationRoofData

