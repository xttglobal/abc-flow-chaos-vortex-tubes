/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.FramedCubicObservable
import ABCFlow.FramedSourceJetTrace

set_option autoImplicit false
noncomputable section
namespace ABCFlow.FramedCubicObservable

theorem frame_mem (a : RationalVector) (B : Fin 3 → RationalVector)
    {Q : JetChecker.Box} {q : Space} (hq : FrameMem B Q q) :
    rationalRow a q ∈ FrameJetLinearCarry.linearBox Q
      (fun j => RationalInterval.point (∑ k, a k * B j k)) := by
  obtain ⟨ζ,hζ,rfl⟩ := hq
  apply FrameJetLinearCarry.linear_mem (rationalRow a) B hζ
  intro j
  rw [row_vector]
  exact RationalInterval.mem_point _

theorem increment_mem {x y : ℝ} {I E : RationalInterval}
    (hx : x ∈ I) (he : y-x ∈ E) : y ∈ I.add E := by
  have h := RationalInterval.add_mem hx he
  have hid : x+(y-x)=y := by ring
  rw [hid] at h
  exact h

end ABCFlow.FramedCubicObservable
