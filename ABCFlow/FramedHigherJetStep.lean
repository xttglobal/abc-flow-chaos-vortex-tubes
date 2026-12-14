/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.RationalTransportedSpatialError
import ABCFlow.FrameCubicForcing
import ABCFlow.DoubletonTangentSemantic

/-! Uniform higher-jet transport over an accepted doubleton source family.
Finite forcing gates, shared center transfer, the entire source displacement,
and exact output-frame reconstruction are combined at the same time and point.
-/

set_option autoImplicit false
noncomputable section
namespace ABCFlow
open TimeTaylor

structure FramedJetContext (m : ℕ) where
  step : DoubletonEndpoint m
  basis : FrameJetBasis
  position_eq : basis.position = step.position
  frame_eq : basis.frame = step.input.remainderFrame
  transfer : Fin 3 → JetChecker.Box

namespace FramedJetContext

def Valid {m : ℕ} (c : FramedJetContext m) : Prop := c.basis.Valid ∧
  ∀ i j : Fin 3, (rationalRowBox (c.step.inverse i) (c.basis.columns j).outputBox).Included
    (c.transfer i j)

instance {m : ℕ} (c : FramedJetContext m) : Decidable c.Valid := by unfold Valid; infer_instance

def Accepted {m : ℕ} (c : FramedJetContext m) : Prop := c.step.Accepted ∧ c.Valid

def world {m : ℕ} (c : FramedJetContext m) (Z : JetChecker.Box) : JetChecker.Box :=
  frameBox c.step.input.remainderFrame Z

theorem center_mem {m : ℕ} (c : FramedJetContext m) (hc : c.Accepted) :
    ∀ i, rationalVector c.step.input.center i ∈ c.basis.position.initialBox i := by
  rw [c.position_eq]
  intro i
  exact RationalInterval.mem_of_included (hc.1.2.1.1 i) (RationalInterval.mem_point _)

theorem center_bounds {m : ℕ} (c : FramedJetContext m) (hc : c.Accepted) :
    DoubletonTangentSemantic.CenterBounds c.step c.transfer := by
  apply DoubletonTangentSemantic.centerBounds_of_endpointVariations c.step hc.1 c.basis.columns
    (fun j => (c.basis.column_position j).trans c.position_eq) hc.2.1.1 ?_ c.transfer hc.2.2
  intro j i
  rw [← c.frame_eq]
  exact hc.2.1.2 j i

theorem time_lt {m : ℕ} (c : FramedJetContext m) (hc : c.Accepted) :
    TrigInterval.magnitude (RationalInterval.point c.step.position.time) < 1/2 := by
  simpa only [c.position_eq] using c.basis.time_lt hc.2.1

/-- Both the persistent and remainder coordinates contribute to this box. -/
theorem offset_mem {m : ℕ} (c : FramedJetContext m) {ξ : Fin m → ℝ} {y : Space}
    (hy : c.step.input.MemAt ξ y) :
    ∀ i, (y-rationalVector c.step.input.center) i ∈ c.step.affine.inputOffset i := by
  obtain ⟨hξ, η, hη, rfl⟩ := hy
  have hj : ∀ j, Fin.addCases ξ η j ∈ c.step.affine.parameters j := by
    intro j
    refine Fin.addCases ?_ ?_ j
    · intro k
      simpa only [DoubletonEndpoint.affine, Fin.addCases_left] using hξ k
    · intro k
      simpa only [DoubletonEndpoint.affine, Fin.addCases_right] using hη k
  have he : c.step.input.point ξ η-rationalVector c.step.input.center =
      affineCombination c.step.affine.inputFrame (Fin.addCases ξ η) := by
    simp only [Doubleton.point, DoubletonEndpoint.affine, affineCombination_join]
    abel
  rw [he]
  exact c.step.affine.inputOffset_mem (Fin.addCases ξ η) hj

theorem reconstruct_mem {m : ℕ} (c : FramedJetContext m) (hc : c.Accepted)
    {O : JetChecker.Box} {z : Space} (hz : ∀ i, rationalRow (c.step.inverse i) z ∈ O i) :
    FrameMem c.step.output.remainderFrame O z := by
  refine ⟨c.step.recenter.coordinates z, ?_, ?_⟩
  · intro i
    simpa only [FrameRecenterCertificate.coordinates, DoubletonEndpoint.recenter,
      rationalRow_apply] using hz i
  · exact (c.step.recenter.reconstruct hc.1.2.1.2.2.2.1 z).symm

end FramedJetContext

namespace FrameQuadraticForcing

theorem projected_frame_mem (f : FrameQuadraticForcing) (hp : f.basis.position.check = true)
    (hb : f.basis.Valid) (hf : f.Valid) (x : Space)
    (hx : ∀ i, x i ∈ f.basis.position.initialBox i) {u v : Space}
    (hu : FrameMem f.basis.frame f.leftBox u) (hv : FrameMem f.basis.frame f.rightBox v)
    (a : RationalVector) :
    rationalRow a (transportedSecondImage (f.basis.position.time : ℝ) x u v 0) ∈ f.projected a := by
  obtain ⟨ζ, hζ, rfl⟩ := hu
  obtain ⟨η, hη, rfl⟩ := hv
  simpa only [transportedSecondImage, map_zero, add_zero] using f.projected_mem hp hb hf x hx hζ hη a

end FrameQuadraticForcing

namespace FramedHigherJetStep

def secondCandidate {m : ℕ} (c : FramedJetContext m) (f : FrameQuadraticForcing)
    (H : JetChecker.Box) (i : Fin 3) : RationalInterval :=
  ((f.projected (c.step.inverse i)).add (FrameJetLinearCarry.linearBox H (c.transfer i))).pad
    (rowMagnitude (c.step.inverse i) * RationalTransportedSpatialError.secondRadius
      (RationalInterval.point c.step.position.time) c.step.affine.inputOffset
      (c.world f.leftBox) (c.world f.rightBox) (c.world H))

def thirdCandidate {m : ℕ} (c : FramedJetContext m) (f : FrameCubicForcing)
    (Q : JetChecker.Box) (i : Fin 3) : RationalInterval :=
  ((f.projected (c.step.inverse i)).add (FrameJetLinearCarry.linearBox Q (c.transfer i))).pad
    (rowMagnitude (c.step.inverse i) * RationalTransportedSpatialError.thirdRadius
      (RationalInterval.point c.step.position.time) c.step.affine.inputOffset
      (c.world f.uBox) (c.world f.vBox) (c.world f.wBox)
      (c.world f.huvBox) (c.world f.huwBox) (c.world f.hvwBox) (c.world Q))

theorem second_center_mem {m : ℕ} (c : FramedJetContext m) (hc : c.Accepted)
    (f : FrameQuadraticForcing) (hfb : f.basis = c.basis) (hf : f.Valid)
    {H : JetChecker.Box} {u v h : Space}
    (hu : FrameMem c.step.input.remainderFrame f.leftBox u)
    (hv : FrameMem c.step.input.remainderFrame f.rightBox v)
    (hh : FrameMem c.step.input.remainderFrame H h) (i : Fin 3) :
    rationalRow (c.step.inverse i) (transportedSecondImage (c.step.position.time : ℝ)
      (rationalVector c.step.input.center) u v h) ∈
      (f.projected (c.step.inverse i)).add (FrameJetLinearCarry.linearBox H (c.transfer i)) := by
  have hp : f.basis.position.check = true := by rw [hfb, c.position_eq]; exact hc.1.1
  have hb : f.basis.Valid := by rw [hfb]; exact hc.2.1
  have hx : ∀ j, rationalVector c.step.input.center j ∈ f.basis.position.initialBox j := by
    rw [hfb]; exact c.center_mem hc
  have hu' : FrameMem f.basis.frame f.leftBox u := by simpa only [hfb, c.frame_eq] using hu
  have hv' : FrameMem f.basis.frame f.rightBox v := by simpa only [hfb, c.frame_eq] using hv
  have hforce := f.projected_frame_mem hp hb hf _ hx hu' hv' (c.step.inverse i)
  rw [hfb, c.position_eq] at hforce
  obtain ⟨ζ, hζ, rfl⟩ := hh
  exact FrameJetLinearCarry.projected_second_mem (c.step.position.time : ℝ)
    (rationalVector c.step.input.center) u v (c.step.inverse i) c.step.input.remainderFrame hζ
    (c.center_bounds hc i) hforce

theorem third_center_mem {m : ℕ} (c : FramedJetContext m) (hc : c.Accepted)
    (f : FrameCubicForcing) (hfb : f.basis = c.basis) (hf : f.Valid)
    {Q : JetChecker.Box} {u v w huv huw hvw q : Space}
    (hu : FrameMem c.step.input.remainderFrame f.uBox u)
    (hv : FrameMem c.step.input.remainderFrame f.vBox v)
    (hw : FrameMem c.step.input.remainderFrame f.wBox w)
    (hhuv : FrameMem c.step.input.remainderFrame f.huvBox huv)
    (hhuw : FrameMem c.step.input.remainderFrame f.huwBox huw)
    (hhvw : FrameMem c.step.input.remainderFrame f.hvwBox hvw)
    (hq : FrameMem c.step.input.remainderFrame Q q) (i : Fin 3) :
    rationalRow (c.step.inverse i) (transportedThirdImage (c.step.position.time : ℝ)
      (rationalVector c.step.input.center) u v w huv huw hvw q) ∈
      (f.projected (c.step.inverse i)).add (FrameJetLinearCarry.linearBox Q (c.transfer i)) := by
  have hp : f.basis.position.check = true := by rw [hfb, c.position_eq]; exact hc.1.1
  have hb : f.basis.Valid := by rw [hfb]; exact hc.2.1
  have hx : ∀ j, rationalVector c.step.input.center j ∈ f.basis.position.initialBox j := by
    rw [hfb]; exact c.center_mem hc
  have hfr : f.basis.frame = c.step.input.remainderFrame := by rw [hfb, c.frame_eq]
  have hforce := f.projected_mem hp hb hf _ hx (hfr ▸ hu) (hfr ▸ hv) (hfr ▸ hw)
    (hfr ▸ hhuv) (hfr ▸ hhuw) (hfr ▸ hhvw) (c.step.inverse i)
  rw [hfb, c.position_eq] at hforce
  obtain ⟨ζ, hζ, rfl⟩ := hq
  exact FrameJetLinearCarry.projected_third_mem _ _ _ _ _ _ _ _ _ c.step.input.remainderFrame
    hζ (c.center_bounds hc i) hforce

/-- The final inclusion gates are rational; the actual image membership is
derived uniformly for every source point and every incoming framed vector. -/
theorem second_sound {m : ℕ} (c : FramedJetContext m) (hc : c.Accepted)
    (f : FrameQuadraticForcing) (hfb : f.basis = c.basis) (hf : f.Valid)
    (H O : JetChecker.Box) (ho : ∀ i, (secondCandidate c f H i).Included (O i))
    {ξ : Fin m → ℝ} {y u v h : Space} (hy : c.step.input.MemAt ξ y)
    (hu : FrameMem c.step.input.remainderFrame f.leftBox u)
    (hv : FrameMem c.step.input.remainderFrame f.rightBox v)
    (hh : FrameMem c.step.input.remainderFrame H h) :
    FrameMem c.step.output.remainderFrame O
      (transportedSecondImage (c.step.position.time : ℝ) y u v h) := by
  apply c.reconstruct_mem hc
  intro i
  apply RationalInterval.mem_of_included (ho i)
  have h := RationalTransportedSpatialError.second_pad_mem (c.step.inverse i)
    (rationalVector c.step.input.center) (c.time_lt hc) (RationalInterval.mem_point c.step.position.time)
    (c.offset_mem hy) hu.world_mem hv.world_mem hh.world_mem
    (second_center_mem c hc f hfb hf hu hv hh i)
  have he : rationalVector c.step.input.center + (y-rationalVector c.step.input.center) = y := by abel
  rw [he] at h
  exact h

theorem third_sound {m : ℕ} (c : FramedJetContext m) (hc : c.Accepted)
    (f : FrameCubicForcing) (hfb : f.basis = c.basis) (hf : f.Valid)
    (Q O : JetChecker.Box) (ho : ∀ i, (thirdCandidate c f Q i).Included (O i))
    {ξ : Fin m → ℝ} {y u v w huv huw hvw q : Space} (hy : c.step.input.MemAt ξ y)
    (hu : FrameMem c.step.input.remainderFrame f.uBox u)
    (hv : FrameMem c.step.input.remainderFrame f.vBox v)
    (hw : FrameMem c.step.input.remainderFrame f.wBox w)
    (hhuv : FrameMem c.step.input.remainderFrame f.huvBox huv)
    (hhuw : FrameMem c.step.input.remainderFrame f.huwBox huw)
    (hhvw : FrameMem c.step.input.remainderFrame f.hvwBox hvw)
    (hq : FrameMem c.step.input.remainderFrame Q q) :
    FrameMem c.step.output.remainderFrame O
      (transportedThirdImage (c.step.position.time : ℝ) y u v w huv huw hvw q) := by
  apply c.reconstruct_mem hc
  intro i
  apply RationalInterval.mem_of_included (ho i)
  have h := RationalTransportedSpatialError.third_pad_mem (c.step.inverse i)
    (rationalVector c.step.input.center) (c.time_lt hc) (RationalInterval.mem_point c.step.position.time)
    (c.offset_mem hy) hu.world_mem hv.world_mem hw.world_mem hhuv.world_mem hhuw.world_mem
    hhvw.world_mem hq.world_mem (third_center_mem c hc f hfb hf hu hv hw hhuv hhuw hhvw hq i)
  have he : rationalVector c.step.input.center + (y-rationalVector c.step.input.center) = y := by abel
  rw [he] at h
  exact h

end FramedHigherJetStep
end ABCFlow

