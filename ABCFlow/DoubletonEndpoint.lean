/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Doubleton
import ABCFlow.AffineEndpointBounds
import ABCFlow.EndpointVariation

/-! Endpoint-only doubleton transport from proved derivative enclosures.
Persistent source parameters and exact frame reconstruction are retained.
No intermediate full-family tube, derivative tube, or raw error box is asserted. -/
set_option autoImplicit false
noncomputable section
namespace ABCFlow

structure DoubletonEndpoint (m : ℕ) where
  input : Doubleton m
  output : Doubleton m
  position : FlowStepCertificate
  inverse : Fin 3 → Fin 3 → ℚ
  derivativeBox : Fin (m+3) → JetChecker.Box

namespace DoubletonEndpoint

def affine {m : ℕ} (c : DoubletonEndpoint m) : AffineStepCertificate (m+3) where
  position := c.position
  inputFrame := Fin.addCases c.input.frame c.input.remainderFrame
  parameters := Fin.addCases c.input.parameters c.input.remainderBox
  outputCenter := c.output.center
  outputFrame := Fin.addCases c.output.frame (fun _ => 0)
  derivativeBox := c.derivativeBox
  outputRemainder := fun _ => RationalInterval.point 0
  derivativeTube := fun _ _ => RationalInterval.point 0
  sinTable := fun _ _ _ => RationalInterval.point 0
  cosTable := fun _ _ _ => RationalInterval.point 0

def recenter {m : ℕ} (c : DoubletonEndpoint m) : FrameRecenterCertificate where
  frame := c.output.remainderFrame
  inverse := c.inverse
  inputBox := fun _ => RationalInterval.point 0
  coordinateBox := c.output.remainderBox

def Valid {m : ℕ} (c : DoubletonEndpoint m) : Prop :=
  (∀ i, (RationalInterval.point (c.input.center i)).Included (c.position.initialBox i)) ∧
  (∀ j, (c.input.parameters j).Included (c.output.parameters j)) ∧
  TrigInterval.magnitude (RationalInterval.point c.position.time) < 1/3 ∧
  c.recenter.InverseValid ∧
  ∀ j, (c.affine.transformedRemainder (c.inverse j)).Included (c.output.remainderBox j)

instance {m : ℕ} (c : DoubletonEndpoint m) : Decidable c.Valid := by
  unfold Valid FrameRecenterCertificate.InverseValid
  infer_instance

def DerivativeBounds {m : ℕ} (c : DoubletonEndpoint m) : Prop :=
  ∀ j i, flowDerivative (c.position.time : ℝ) (rationalVector c.input.center)
    (rationalVector (c.affine.inputFrame j)) i ∈ c.derivativeBox j i

def Accepted {m : ℕ} (c : DoubletonEndpoint m) : Prop :=
  c.position.check = true ∧ c.Valid ∧ c.DerivativeBounds

theorem sound {m : ℕ} (c : DoubletonEndpoint m) (h : c.Accepted)
    {ξ : Fin m → ℝ} {y : Space} (hy : c.input.MemAt ξ y) :
    c.output.MemAt ξ (coverFlow (c.position.time : ℝ) y) := by
  obtain ⟨hp,hv,hd⟩ := h
  obtain ⟨hξ,η,hη,rfl⟩ := hy
  have hx (i : Fin 3) : rationalVector c.input.center i ∈ c.position.initialBox i :=
    RationalInterval.mem_of_included (hv.1 i) (RationalInterval.mem_point _)
  have hj : ∀ j, Fin.addCases ξ η j ∈ c.affine.parameters j := by
    intro j
    refine Fin.addCases ?_ ?_ j
    · intro k
      simpa only [affine, Fin.addCases_left] using hξ k
    · intro k
      simpa only [affine, Fin.addCases_right] using hη k
  let r := coverFlow (c.position.time : ℝ) (c.input.point ξ η) -
    rationalVector c.output.center - affineCombination c.output.frame ξ
  let η' := c.recenter.coordinates r
  have hr (j : Fin 3) : η' j ∈ c.output.remainderBox j := by
    have hh := c.affine.transformed_remainder_mem_of_bounds hp hv.2.2.1
      (rationalVector c.input.center) hx hd (Fin.addCases ξ η) hj (c.inverse j)
    apply RationalInterval.mem_of_included (hv.2.2.2.2 j)
    simpa only [affine, affineCombination_join, affineCombination_zero, add_zero,
      ← add_assoc, Doubleton.point, rationalRow_apply, r, η',
      FrameRecenterCertificate.coordinates, recenter] using hh
  refine ⟨fun j => RationalInterval.mem_of_included (hv.2.1 j) (hξ j),η',hr,?_⟩
  have he := c.recenter.reconstruct hv.2.2.2.1 r
  change coverFlow (c.position.time : ℝ) (c.input.point ξ η) =
    rationalVector c.output.center + affineCombination c.output.frame ξ +
      affineCombination c.output.remainderFrame η'
  rw [show affineCombination c.output.remainderFrame η' = r from he]
  dsimp [r]
  abel

end DoubletonEndpoint

namespace DoubletonEndpointTrace

def finish {m : ℕ} (initial : Doubleton m) : List (DoubletonEndpoint m) → Doubleton m
  | [] => initial
  | c::cs => finish c.output cs

def elapsed {m : ℕ} : List (DoubletonEndpoint m) → ℚ
  | [] => 0
  | c::cs => c.position.time + elapsed cs

def Accepted {m : ℕ} (initial : Doubleton m) : List (DoubletonEndpoint m) → Prop
  | [] => True
  | c::cs => initial=c.input ∧ c.Accepted ∧ Accepted c.output cs

theorem sound {m : ℕ} (initial : Doubleton m) (cs : List (DoubletonEndpoint m))
    (h : Accepted initial cs) {ξ : Fin m → ℝ} {x : Space} (hx : initial.MemAt ξ x) :
    (finish initial cs).MemAt ξ (coverFlow (elapsed cs : ℝ) x) := by
  induction cs generalizing initial x with
  | nil => simpa [finish,elapsed] using hx
  | cons c cs ih =>
    obtain ⟨he,hc,ht⟩ := h
    rw [he] at hx
    have hh := c.sound hc hx
    simp only [finish, elapsed, Rat.cast_add, add_comm (c.position.time : ℝ), Flow.map_add]
    exact ih c.output ht hh

theorem accepted_append {m : ℕ} (initial : Doubleton m) (as bs : List (DoubletonEndpoint m)) :
    Accepted initial (as++bs) ↔ Accepted initial as ∧ Accepted (finish initial as) bs := by
  induction as generalizing initial with
  | nil => simp [Accepted,finish]
  | cons c cs ih => simp [Accepted,finish,ih,and_assoc]

theorem elapsed_append {m : ℕ} (as bs : List (DoubletonEndpoint m)) :
    elapsed (as++bs) = elapsed as + elapsed bs := by
  induction as with
  | nil => simp [elapsed]
  | cons c cs ih => simp [elapsed,ih,add_assoc]

end DoubletonEndpointTrace
end ABCFlow
