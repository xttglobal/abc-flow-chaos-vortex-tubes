/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.DoubletonTangent

/-! Sharper tangent transport over unchanged accepted C0 doubleton steps.

The projected center-column theorem is separate from the rational radius and
output checks. Three proved endpoint columns can therefore be shared by
two (or more) tangent directions without changing the C0 derivative boxes.
This companion does not assert any numerical certificate or derivative tube.
-/
set_option autoImplicit false
noncomputable section
namespace ABCFlow
namespace DoubletonTangentSemantic

/-- This premise depends only on the original step and a projected transfer,
not on a propagated tangent direction or its interval coordinates. -/
def CenterBounds {m : ℕ} (step : DoubletonEndpoint m)
    (transfer : Fin 3 → JetChecker.Box) : Prop :=
  ∀ i j, rationalRow (step.inverse i)
    (flowDerivative (step.position.time : ℝ) (rationalVector step.input.center)
      (rationalVector (step.input.remainderFrame j))) ∈ transfer i j

theorem centerBounds_of_columns {m : ℕ} (step : DoubletonEndpoint m)
    (columns transfer : Fin 3 → JetChecker.Box)
    (hd : ∀ j k, flowDerivative (step.position.time : ℝ)
      (rationalVector step.input.center) (rationalVector (step.input.remainderFrame j)) k
        ∈ columns j k)
    (hq : ∀ i j, (rationalRowBox (step.inverse i) (columns j)).Included (transfer i j)) :
    CenterBounds step transfer := by
  intro i j
  exact RationalInterval.mem_of_included (hq i j) (rationalRowBox_mem _ (hd j))

/-- Fresh derivative prefixes must use the same position certificate and
the same actual input remainder-frame directions. -/
theorem centerBounds_of_endpointVariations {m : ℕ} (step : DoubletonEndpoint m)
    (hc : step.Accepted) (v : Fin 3 → EndpointVariation)
    (hp : ∀ j, (v j).position = step.position)
    (hv : ∀ j, (v j).Valid)
    (hu : ∀ j k, (RationalInterval.point (step.input.remainderFrame j k)).Included
      ((v j).directionBox k))
    (transfer : Fin 3 → JetChecker.Box)
    (hq : ∀ i j, (rationalRowBox (step.inverse i) (v j).outputBox).Included (transfer i j)) :
    CenterBounds step transfer := by
  apply centerBounds_of_columns step (fun j => (v j).outputBox) transfer ?_ hq
  intro j k
  have hpj : (v j).position.check = true := by
    rw [hp j]
    exact hc.1
  have hx : ∀ i, rationalVector step.input.center i ∈ (v j).position.initialBox i := by
    intro i
    rw [hp j]
    exact RationalInterval.mem_of_included (hc.2.1.1 i) (RationalInterval.mem_point _)
  have huj : ∀ i, rationalVector (step.input.remainderFrame j) i ∈ (v j).directionBox i := by
    intro i
    exact RationalInterval.mem_of_included (hu j i) (RationalInterval.mem_point _)
  have h := (v j).sound hpj (hv j) (rationalVector step.input.center)
    (rationalVector (step.input.remainderFrame j)) hx huj k
  simpa only [hp j] using h

/-- The center columns of an accepted step remain an admissible producer. -/
theorem centerBounds_of_old {m : ℕ} (c : DoubletonTangent m)
    (hc : c.step.Accepted) (hv : c.Valid) : CenterBounds c.step c.transfer := by
  apply centerBounds_of_columns c.step
    (fun j => c.step.derivativeBox (Fin.natAdd m j)) c.transfer ?_ hv.2.2.2.2.1
  intro j k
  simpa only [DoubletonEndpoint.affine, Fin.addCases_right] using hc.2.2 (Fin.natAdd m j) k

def ResidualValid {m : ℕ} (c : DoubletonTangent m) : Prop :=
  0 ≤ c.offsetRadius ∧
  RationalTransportBounds.boxSquaredMagnitude c.step.affine.inputOffset ≤ c.offsetRadius^2 ∧
  0 ≤ c.inputRadius ∧
  RationalTransportBounds.boxSquaredMagnitude
    (frameBox c.step.input.remainderFrame c.inputBox) ≤ c.inputRadius^2 ∧
  ∀ i, (c.candidate i).Included (c.outputBox i)

instance {m : ℕ} (c : DoubletonTangent m) : Decidable (ResidualValid c) := by
  unfold ResidualValid
  infer_instance

theorem residualValid_of_old {m : ℕ} (c : DoubletonTangent m) (hv : c.Valid) :
    ResidualValid c :=
  ⟨hv.1, hv.2.1, hv.2.2.1, hv.2.2.2.1, hv.2.2.2.2.2⟩

theorem projected_mem {m : ℕ} (c : DoubletonTangent m) (hc : c.step.Accepted)
    (hq : CenterBounds c.step c.transfer) (hv : ResidualValid c)
    {ξ : Fin m → ℝ} {y : Space} (hy : c.step.input.MemAt ξ y)
    {ζ : Fin 3 → ℝ} (hζ : ∀ j, ζ j ∈ c.inputBox j) (i : Fin 3) :
    rationalRow (c.step.inverse i) (flowDerivative (c.step.position.time : ℝ) y
      (affineCombination c.step.input.remainderFrame ζ)) ∈ c.candidate i := by
  obtain ⟨hp,hvalid,hd⟩ := hc
  obtain ⟨hr,hr2,hs,hs2,ho⟩ := hv
  obtain ⟨hξ,η,hη,rfl⟩ := hy
  let x := rationalVector c.step.input.center
  let δ := affineCombination c.step.affine.inputFrame (Fin.addCases ξ η)
  let u := affineCombination c.step.input.remainderFrame ζ
  have hj : ∀ j, Fin.addCases ξ η j ∈ c.step.affine.parameters j := by
    intro j
    refine Fin.addCases ?_ ?_ j
    · intro k
      simpa only [DoubletonEndpoint.affine, Fin.addCases_left] using hξ k
    · intro k
      simpa only [DoubletonEndpoint.affine, Fin.addCases_right] using hη k
  have hδ : ∀ k, δ k ∈ c.step.affine.inputOffset k :=
    c.step.affine.inputOffset_mem (Fin.addCases ξ η) hj
  have hu : ∀ k, u k ∈ frameBox c.step.input.remainderFrame c.inputBox k :=
    frameBox_mem c.step.input.remainderFrame c.inputBox hζ
  have hcol (j : Fin 3) : rationalRow (c.step.inverse i)
      (flowDerivative (c.step.position.time : ℝ) x
        (rationalVector (c.step.input.remainderFrame j))) ∈ c.transfer i j := hq i j
  have hn : rationalRow (c.step.inverse i) (flowDerivative (c.step.position.time : ℝ) x u) ∈
      RationalInterval.sum Finset.univ (fun j => (c.inputBox j).mul (c.transfer i j)) := by
    simp only [u, affineCombination, map_sum, map_smul, smul_eq_mul]
    exact RationalInterval.sum_mem Finset.univ _ _
      (fun j _ => RationalInterval.mul_mem (hζ j) (hcol j))
  have he := RationalTransportBounds.derivative_error_le hvalid.2.2.1
    (RationalInterval.mem_point c.step.position.time) x hδ hu hr hr2 hs hs2
  have hrow := (rationalRow_abs_le (c.step.inverse i) _).trans
    (mul_le_mul_of_nonneg_left he (by exact_mod_cast rowMagnitude_nonneg (c.step.inverse i)))
  have hpad : rationalRow (c.step.inverse i)
      (flowDerivative (c.step.position.time : ℝ) (x+δ) u) ∈ c.candidate i := by
    apply RationalInterval.pad_mem hn
    rw [← map_sub]
    simpa only [Rat.cast_mul] using hrow
  simpa only [x, δ, u, Doubleton.point, DoubletonEndpoint.affine,
    affineCombination_join, ← add_assoc] using hpad

theorem sound {m : ℕ} (c : DoubletonTangent m) (hc : c.step.Accepted)
    (hq : CenterBounds c.step c.transfer) (hv : ResidualValid c)
    {ξ : Fin m → ℝ} {y u : Space} (hy : c.step.input.MemAt ξ y)
    (hu : FrameMem c.step.input.remainderFrame c.inputBox u) :
    FrameMem c.step.output.remainderFrame c.outputBox
      (flowDerivative (c.step.position.time : ℝ) y u) := by
  obtain ⟨ζ,hζ,rfl⟩ := hu
  let w := flowDerivative (c.step.position.time : ℝ) y
    (affineCombination c.step.input.remainderFrame ζ)
  refine ⟨c.step.recenter.coordinates w, ?_, ?_⟩
  · intro i
    have hh := RationalInterval.mem_of_included (hv.2.2.2.2 i)
      (projected_mem c hc hq hv hy hζ i)
    simpa only [FrameRecenterCertificate.coordinates, DoubletonEndpoint.recenter,
      rationalRow_apply, w] using hh
  · exact (c.step.recenter.reconstruct hc.2.1.2.2.2.1 w).symm

namespace Trace

def Accepted {m : ℕ} (D : Doubleton m) (C : JetChecker.Box) :
    List (DoubletonTangent m) → Prop
  | [] => True
  | c::cs => D=c.step.input ∧ C=c.inputBox ∧ c.step.Accepted ∧
      CenterBounds c.step c.transfer ∧ ResidualValid c ∧ Accepted c.step.output c.outputBox cs

theorem sound {m : ℕ} (D : Doubleton m) (C : JetChecker.Box) (cs : List (DoubletonTangent m))
    (h : Accepted D C cs) {ξ : Fin m → ℝ} {x u : Space}
    (hx : D.MemAt ξ x) (hu : FrameMem D.remainderFrame C u) :
    FrameMem (DoubletonTangentTrace.finishState D cs).remainderFrame
      (DoubletonTangentTrace.finishBox C cs)
      (flowDerivative (DoubletonTangentTrace.elapsed cs : ℝ) x u) := by
  induction cs generalizing D C x u with
  | nil => simpa [DoubletonTangentTrace.finishState, DoubletonTangentTrace.finishBox,
      DoubletonTangentTrace.elapsed, flowDerivative] using hu
  | cons c cs ih =>
    obtain ⟨hD,hC,hc,hq,hv,ht⟩ := h
    subst D
    subst C
    have hx' := c.step.sound hc hx
    have hu' := DoubletonTangentSemantic.sound c hc hq hv hx hu
    have hh := ih c.step.output c.outputBox ht hx' hu'
    simpa only [DoubletonTangentTrace.finishState, DoubletonTangentTrace.finishBox,
      DoubletonTangentTrace.elapsed, Rat.cast_add, add_comm (c.step.position.time : ℝ),
      flowDerivative_add, ContinuousLinearMap.comp_apply] using hh

end Trace
end DoubletonTangentSemantic
end ABCFlow
