/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import CanonicalProjectedEvent

/-! A short accepted scalar suffix can replace the canonical last-state box.
The same actual event, source domain, and grouped section field are retained. -/
set_option autoImplicit false
namespace ABCFlow.CanonicalProjectedEvent
open Set
variable {e : Fin 9} {B : SectionLegWindow e} {S : Set Plane}

theorem scalarTube_add (c : QuadraticTangentStepCertificate) (j : Fin 2)
    (a s : RationalVector) (I : RationalInterval) :
    ScalarTangentTube.tube c j a s I =
      (ScalarTangentTube.tube c j a s ⟨0,0⟩).add I := by
  unfold ScalarTangentTube.tube ScalarTangentTube.predictorTube
    ScalarTangentTube.remainderTube RationalInterval.pad RationalInterval.add
  congr 1 <;> ring

theorem Model.scalarTube_mem (M : Model e B S) (a s : RationalVector)
    (I : RationalInterval) {v : Plane} {j : Fin 2}
    (hs : ∃ ξ, ScalarTangentStep.Carries M.step.input s I ξ
      (coverFlow (M.initialTime : ℝ) ((Geometry.rectangles (Geometry.source e)).chart v)) j
      (flowDerivative (M.initialTime : ℝ) ((Geometry.rectangles (Geometry.source e)).chart v)
        (SectionLegWindow.sourceDirection e j)))
    {t : ℝ} (ht : t ∈ Icc B.window.left B.window.right) :
    rationalRow a (flowDerivative t ((Geometry.rectangles (Geometry.source e)).chart v)
      (SectionLegWindow.sourceDirection e j)) ∈ ScalarTangentTube.tube M.step j a s I := by
  obtain ⟨ξ, hcarry⟩ := hs
  have hlocal : t - (M.initialTime : ℝ) ∈ Icc 0 (M.step.position.base.position.time : ℝ) := by
    rw [M.left, M.right] at ht
    constructor <;> linarith [ht.1, ht.2]
  have hh := ScalarTangentTube.tube_sound M.step M.checked hcarry hlocal a
  have hd : flowDerivative (t - (M.initialTime : ℝ))
      (coverFlow (M.initialTime : ℝ) ((Geometry.rectangles (Geometry.source e)).chart v))
      (flowDerivative (M.initialTime : ℝ) ((Geometry.rectangles (Geometry.source e)).chart v)
        (SectionLegWindow.sourceDirection e j)) =
      flowDerivative t ((Geometry.rectangles (Geometry.source e)).chart v)
        (SectionLegWindow.sourceDirection e j) := by
    rw [← ContinuousLinearMap.comp_apply, ← flowDerivative_add, sub_add_cancel]
  simpa only [hd] using hh

def Model.scalarEntry (M : Model e B S) (n : ℕ) (positionTilt : Fin 3 → ℚ)
    (rowTilt : Fin 2 → ℚ) (terminal : Fin 2 → RationalVector)
    (bounds : Fin 2 → Fin 2 → RationalInterval)
    (k : Fin 2 → ℤ) (reflect : Fin 2 → Bool) (i j : Fin 2) : RationalInterval :=
  let q := RectangleSources.tiltedCoordinateRow (Geometry.target e) i (rowTilt i)
  EventInterval.correctedRow (ScalarTangentTube.tube M.step j q (terminal i) (bounds i j))
    (M.step.tubeBox j 2)
    (CorrelatedSectionFieldRange.row n q (M.position positionTilt) k reflect) (M.fieldBox 2)

theorem Model.scalarEntry_add (M : Model e B S) (n : ℕ) (positionTilt : Fin 3 → ℚ)
    (rowTilt : Fin 2 → ℚ) (terminal : Fin 2 → RationalVector)
    (bounds : Fin 2 → Fin 2 → RationalInterval)
    (k : Fin 2 → ℤ) (reflect : Fin 2 → Bool) (i j : Fin 2) :
    M.scalarEntry n positionTilt rowTilt terminal bounds k reflect i j =
      (M.scalarEntry n positionTilt rowTilt terminal (fun _ _ => ⟨0,0⟩) k reflect i j).add
        (bounds i j) := by
  dsimp only [Model.scalarEntry]
  rw [scalarTube_add]
  unfold EventInterval.correctedRow RationalInterval.add
  congr 1 <;> ring

theorem Model.scalarEntry_mem (M : Model e B S) (n : ℕ) (positionTilt : Fin 3 → ℚ)
    (rowTilt : Fin 2 → ℚ) (terminal : Fin 2 → RationalVector)
    (bounds : Fin 2 → Fin 2 → RationalInterval)
    (k : Fin 2 → ℤ) (reflect : Fin 2 → Bool) {v : Plane} (hv : v ∈ S) (i j : Fin 2)
    (hs : ∃ ξ, ScalarTangentStep.Carries M.step.input (terminal i) (bounds i j) ξ
      (coverFlow (M.initialTime : ℝ) ((Geometry.rectangles (Geometry.source e)).chart v)) j
      (flowDerivative (M.initialTime : ℝ) ((Geometry.rectangles (Geometry.source e)).chart v)
        (SectionLegWindow.sourceDirection e j))) :
    B.mapDerivative v (HSet.coordinateDirection j) i ∈
      M.scalarEntry n positionTilt rowTilt terminal bounds k reflect i j := by
  let u : HSet.square := ⟨v, M.square hv⟩
  have ht : B.time u ∈ Icc B.window.left B.window.right := B.window.hitTime_mem (B.input u)
  have hF : ∀ a, field (B.point u) a ∈ M.fieldBox a := M.field_mem v hv _ ht
  have hne : field (coverFlow (B.time u)
      ((Geometry.rectangles (Geometry.source e)).chart v)) 2 ≠ 0 := by
    have hp : (0 : ℝ) < (M.fieldBox 2).lo := by exact_mod_cast M.positive
    exact (hp.trans_le (hF 2).1).ne'
  have hz : B.point u 2 = sectionLevel (B.offset 2) :=
    (B.window.hitPoint_level (B.input u)).trans B.level_eq
  rw [B.mapDerivative_coordinate u i j,
    ← SectionLegWindow.tiltedRow_eventPointDerivative e i (rowTilt i) (B.time u) _
      (SectionLegWindow.sourceDirection e j) hne]
  apply EventInterval.correctedRow_mem (SectionLegWindow.tiltedRow e i (rowTilt i)) M.positive
  · rw [← RectangleSources.tiltedCoordinateRow_target]
    exact M.scalarTube_mem _ (terminal i) (bounds i j) hs ht
  · have hlocal : B.time u - (M.initialTime : ℝ) ∈
        Icc 0 (M.step.position.base.position.time : ℝ) := by
      rw [M.left, M.right] at ht
      constructor <;> linarith [ht.1, ht.2]
    obtain ⟨ξ, hrep⟩ := M.represents v hv
    have hh := M.step.tube_sound M.checked (hrep j).1 (hrep j).2 hlocal 2
    have hd : flowDerivative (B.time u - (M.initialTime : ℝ))
        (coverFlow (M.initialTime : ℝ) ((Geometry.rectangles (Geometry.source e)).chart v))
        (flowDerivative (M.initialTime : ℝ) ((Geometry.rectangles (Geometry.source e)).chart v)
          (SectionLegWindow.sourceDirection e j)) =
        flowDerivative (B.time u) ((Geometry.rectangles (Geometry.source e)).chart v)
          (SectionLegWindow.sourceDirection e j) := by
      rw [← ContinuousLinearMap.comp_apply, ← flowDerivative_add, sub_add_cancel]
    simpa only [hd] using hh
  · rw [← RectangleSources.tiltedCoordinateRow_target]
    exact CorrelatedSectionFieldRange.row_mem n _ hz (M.position_mem positionTilt hv) k reflect
  · exact hF 2

end ABCFlow.CanonicalProjectedEvent
