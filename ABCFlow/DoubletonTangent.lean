/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.LegacyDoubletonTangent
import ABCFlow.DoubletonEndpoint
import ABCFlow.FunctionalCenteredShooting

/-! Reuse accepted center derivatives for actual tangent transport over an
entire doubleton. Only moving-frame endpoint columns and a global spatial
derivative pad are used; no new trajectory or derivative tube is assumed. -/
set_option autoImplicit false
noncomputable section
namespace ABCFlow

def frameBox (B : Fin 3 → RationalVector) (C : JetChecker.Box) : JetChecker.Box :=
  fun i => RationalInterval.sum Finset.univ (fun j =>
    (C j).mul (RationalInterval.point (B j i)))

theorem frameBox_mem (B : Fin 3 → RationalVector) (C : JetChecker.Box)
    {ζ : Fin 3 → ℝ} (hζ : ∀ j, ζ j ∈ C j) (i : Fin 3) :
    affineCombination B ζ i ∈ frameBox B C i := by
  simpa only [frameBox, affineCombination, Finset.sum_apply, Pi.smul_apply, smul_eq_mul,
    rationalVector] using RationalInterval.sum_mem Finset.univ
      (fun j => (C j).mul (RationalInterval.point (B j i)))
      (fun j => ζ j*(B j i : ℝ))
      (fun j _ => RationalInterval.mul_mem (hζ j) (RationalInterval.mem_point _))

def FrameMem (B : Fin 3 → RationalVector) (C : JetChecker.Box) (u : Space) : Prop :=
  ∃ ζ : Fin 3 → ℝ, (∀ i, ζ i ∈ C i) ∧ u=affineCombination B ζ

theorem FrameMem.world_mem {B : Fin 3 → RationalVector} {C : JetChecker.Box} {u : Space}
    (h : FrameMem B C u) : ∀ i, u i ∈ frameBox B C i := by
  obtain ⟨ζ,hζ,rfl⟩ := h
  exact frameBox_mem B C hζ

structure DoubletonTangent (m : ℕ) where
  step : DoubletonEndpoint m
  inputBox : JetChecker.Box
  outputBox : JetChecker.Box
  transfer : Fin 3 → JetChecker.Box
  offsetRadius : ℚ
  inputRadius : ℚ

namespace DoubletonTangent

def candidate {m : ℕ} (c : DoubletonTangent m) (i : Fin 3) : RationalInterval :=
  (RationalInterval.sum Finset.univ (fun j => (c.inputBox j).mul (c.transfer i j))).pad
    (rowMagnitude (c.step.inverse i) * RationalTransportBounds.derivativePad
      (RationalInterval.point c.step.position.time) c.offsetRadius c.inputRadius)

def Valid {m : ℕ} (c : DoubletonTangent m) : Prop :=
  0 ≤ c.offsetRadius ∧
  RationalTransportBounds.boxSquaredMagnitude c.step.affine.inputOffset ≤ c.offsetRadius^2 ∧
  0 ≤ c.inputRadius ∧
  RationalTransportBounds.boxSquaredMagnitude (frameBox c.step.input.remainderFrame c.inputBox) ≤ c.inputRadius^2 ∧
  (∀ i j, (rationalRowBox (c.step.inverse i) (c.step.derivativeBox (Fin.natAdd m j))).Included (c.transfer i j)) ∧
  ∀ i, (c.candidate i).Included (c.outputBox i)

instance {m : ℕ} (c : DoubletonTangent m) : Decidable c.Valid := by
  unfold Valid
  infer_instance

theorem projected_mem {m : ℕ} (c : DoubletonTangent m) (hc : c.step.Accepted) (hv : c.Valid)
    {ξ : Fin m → ℝ} {y : Space} (hy : c.step.input.MemAt ξ y)
    {ζ : Fin 3 → ℝ} (hζ : ∀ j, ζ j ∈ c.inputBox j) (i : Fin 3) :
    rationalRow (c.step.inverse i) (flowDerivative (c.step.position.time : ℝ) y
      (affineCombination c.step.input.remainderFrame ζ)) ∈ c.candidate i := by
  obtain ⟨hp,hvalid,hd⟩ := hc
  obtain ⟨hr,hr2,hs,hs2,hq,ho⟩ := hv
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
        (rationalVector (c.step.input.remainderFrame j))) ∈ c.transfer i j := by
    apply RationalInterval.mem_of_included (hq i j)
    apply rationalRowBox_mem
    intro k
    simpa only [DoubletonEndpoint.affine, Fin.addCases_right] using hd (Fin.natAdd m j) k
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

theorem sound {m : ℕ} (c : DoubletonTangent m) (hc : c.step.Accepted) (hv : c.Valid)
    {ξ : Fin m → ℝ} {y u : Space} (hy : c.step.input.MemAt ξ y)
    (hu : FrameMem c.step.input.remainderFrame c.inputBox u) :
    FrameMem c.step.output.remainderFrame c.outputBox
      (flowDerivative (c.step.position.time : ℝ) y u) := by
  obtain ⟨ζ,hζ,rfl⟩ := hu
  let w := flowDerivative (c.step.position.time : ℝ) y
    (affineCombination c.step.input.remainderFrame ζ)
  refine ⟨c.step.recenter.coordinates w, ?_, ?_⟩
  · intro i
    have hh := RationalInterval.mem_of_included (hv.2.2.2.2.2 i) (c.projected_mem hc hv hy hζ i)
    simpa only [FrameRecenterCertificate.coordinates, DoubletonEndpoint.recenter,
      rationalRow_apply, w] using hh
  · exact (c.step.recenter.reconstruct hc.2.1.2.2.2.1 w).symm

end DoubletonTangent

namespace DoubletonTangentTrace

def finishState {m : ℕ} (initial : Doubleton m) : List (DoubletonTangent m) → Doubleton m
  | [] => initial
  | c::cs => finishState c.step.output cs
def finishBox {m : ℕ} (initial : JetChecker.Box) : List (DoubletonTangent m) → JetChecker.Box
  | [] => initial
  | c::cs => finishBox c.outputBox cs
def elapsed {m : ℕ} : List (DoubletonTangent m) → ℚ
  | [] => 0
  | c::cs => c.step.position.time + elapsed cs
def Accepted {m : ℕ} (D : Doubleton m) (C : JetChecker.Box) : List (DoubletonTangent m) → Prop
  | [] => True
  | c::cs => D=c.step.input ∧ C=c.inputBox ∧ c.step.Accepted ∧ c.Valid ∧ Accepted c.step.output c.outputBox cs

theorem sound {m : ℕ} (D : Doubleton m) (C : JetChecker.Box) (cs : List (DoubletonTangent m))
    (h : Accepted D C cs) {ξ : Fin m → ℝ} {x u : Space}
    (hx : D.MemAt ξ x) (hu : FrameMem D.remainderFrame C u) :
    FrameMem (finishState D cs).remainderFrame (finishBox C cs)
      (flowDerivative (elapsed cs : ℝ) x u) := by
  induction cs generalizing D C x u with
  | nil => simpa [finishState,finishBox,elapsed,flowDerivative] using hu
  | cons c cs ih =>
    obtain ⟨hD,hC,hc,hv,ht⟩ := h
    subst D
    subst C
    have hx' := c.step.sound hc hx
    have hu' := c.sound hc hv hx hu
    have hh := ih c.step.output c.outputBox ht hx' hu'
    simpa only [finishState,finishBox,elapsed,Rat.cast_add,
      add_comm (c.step.position.time : ℝ), flowDerivative_add, ContinuousLinearMap.comp_apply] using hh

end DoubletonTangentTrace
end ABCFlow
