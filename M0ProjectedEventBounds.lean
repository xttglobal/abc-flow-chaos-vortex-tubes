/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import M0CorrelatedEventBounds
import ScalarTangentTube

/-! Project the final accepted tangent step before taking interval hulls.
The original canonical remainder box already supplies Carries, so no new
scalar propagation through the 74-step prefix is required. -/

set_option autoImplicit false
namespace ABCFlow.M0ProjectedEventBounds
open Set M0EventSource
open M0CorrelatedEventBounds (B)

def projectedTube (a s : RationalVector) (j : Fin 2) : RationalInterval :=
  ScalarTangentTube.tube M0QuadraticTangentTrace.step74 j a s
    (QuadraticStepCertificate.rowBox s (M0QuadraticTangentTrace.step74.inputBox j))

theorem projectedTube_mem (a s : RationalVector) (u : HSet.square) (j : Fin 2)
    {t : ℝ} (ht : t ∈ Icc (left : ℝ) (right : ℝ)) :
    rationalRow a (flowDerivative t ((Geometry.rectangles 4).chart u)
      ((Geometry.rectangles 4).chartDerivative (HSet.coordinateDirection j))) ∈
      projectedTube a s j := by
  let c := M0QuadraticTangentTrace.step74
  let x := (Geometry.rectangles 4).chart u
  let v := (Geometry.rectangles 4).chartDerivative (HSet.coordinateDirection j)
  have hp := QuadraticTangentTrace.sound M0QuadraticTangentTrace.state0
    M0EventCovering.before M0EventCovering.before_accepted
    (M0QuadraticTangentTrace.initial_represents u.property j)
  have hr : c.input.Represents (u : Plane) (coverFlow (left : ℝ) x) j
      (flowDerivative (left : ℝ) x v) := by
    simpa only [M0EventCovering.before_elapsed] using! hp
  have carries : ScalarTangentStep.Carries c.input s
      (QuadraticStepCertificate.rowBox s (c.inputBox j)) (u : Plane)
      (coverFlow (left : ℝ) x) j (flowDerivative (left : ℝ) x v) := by
    obtain ⟨hP, ζ, hζ, hv⟩ := hr
    exact ⟨hP, ζ, hζ, hv, QuadraticStepCertificate.rowBox_mem s hζ⟩
  have hstep : left + c.position.base.position.time = right := by decide +kernel
  have hstep' : (left : ℝ) + c.position.base.position.time = (right : ℝ) := by
    exact_mod_cast hstep
  have hlocal : t - (left : ℝ) ∈ Icc 0 (c.position.base.position.time : ℝ) := by
    constructor <;> linarith [ht.1, ht.2]
  have hh := ScalarTangentTube.tube_sound c M0QuadraticTangentTrace.step74_accepted
    carries hlocal a
  have hd : flowDerivative (t - (left : ℝ)) (coverFlow (left : ℝ) x)
      (flowDerivative (left : ℝ) x v) = flowDerivative t x v := by
    rw [← ContinuousLinearMap.comp_apply, ← flowDerivative_add, sub_add_cancel]
  simpa only [hd, projectedTube, c, x, v] using hh

def entry (n : ℕ) (positionTilt : Fin 3 → ℚ) (rowTilt : Fin 2 → ℚ)
    (terminal : Fin 2 → RationalVector) (i j : Fin 2) : RationalInterval :=
  let q := RectangleSources.tiltedCoordinateRow 5 i (rowTilt i)
  EventInterval.correctedRow (projectedTube q (terminal i) j)
    (tangentTube j 2) (M0CorrelatedEventBounds.projectedField n positionTilt q) (fieldBox 2)

theorem entry_mem (n : ℕ) (positionTilt : Fin 3 → ℚ) (rowTilt : Fin 2 → ℚ)
    (terminal : Fin 2 → RationalVector) (u : HSet.square) (i j : Fin 2) :
    B.mapDerivative u (HSet.coordinateDirection j) i ∈
      entry n positionTilt rowTilt terminal i j := by
  have hpos : 0 < (fieldBox 2).lo := by decide +kernel
  have ht := M0CorrelatedEventBounds.hit_time u
  have hFU := M0EventCovering.field_tangent u.property ht
  have hF : ∀ k, field (B.point u) k ∈ fieldBox k := hFU.1
  have hne : field (coverFlow (B.time u)
      ((Geometry.rectangles (Geometry.source 5)).chart u)) 2 ≠ 0 := by
    have hp : (0 : ℝ) < (fieldBox 2).lo := by exact_mod_cast hpos
    exact (hp.trans_le (hF 2).1).ne'
  rw [B.mapDerivative_coordinate u i j,
    ← SectionLegWindow.tiltedRow_eventPointDerivative 5 i (rowTilt i) (B.time u) _
      (SectionLegWindow.sourceDirection 5 j) hne]
  apply EventInterval.correctedRow_mem (SectionLegWindow.tiltedRow 5 i (rowTilt i)) hpos
  · rw [← RectangleSources.tiltedCoordinateRow_target]
    exact projectedTube_mem _ (terminal i) u j ht
  · exact hFU.2 j 2
  · rw [← RectangleSources.tiltedCoordinateRow_target]
    exact M0CorrelatedEventBounds.projectedField_mem n positionTilt _ u
  · exact hF 2

def derivativeBox (n : ℕ) (positionTilt : Fin 3 → ℚ) (rowTilt : Fin 2 → ℚ)
    (terminal : Fin 2 → RationalVector) : ConeHullCertificate.Box :=
  ⟨entry n positionTilt rowTilt terminal 0 0, entry n positionTilt rowTilt terminal 0 1,
    entry n positionTilt rowTilt terminal 1 0, entry n positionTilt rowTilt terminal 1 1⟩

theorem actual_derivative_encloses (n : ℕ) (positionTilt : Fin 3 → ℚ)
    (rowTilt : Fin 2 → ℚ) (terminal : Fin 2 → RationalVector) :
    ConeSecants.Encloses B.mapDerivative HSet.square
      (derivativeBox n positionTilt rowTilt terminal) := by
  intro u hu
  exact ⟨entry_mem n positionTilt rowTilt terminal ⟨u, hu⟩ 0 0,
    entry_mem n positionTilt rowTilt terminal ⟨u, hu⟩ 0 1,
    entry_mem n positionTilt rowTilt terminal ⟨u, hu⟩ 1 0,
    entry_mem n positionTilt rowTilt terminal ⟨u, hu⟩ 1 1⟩

end ABCFlow.M0ProjectedEventBounds
