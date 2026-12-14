/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import CorrelatedSectionFieldRange
import EventPositionBox
import ScalarTangentTube

/-! Reuse an already accepted original tangent trace at its final step.
The hypotheses are its existing semantic outputs. No scalar sidecar,
source reintegration, or stronger event-time assumption is introduced. -/
set_option autoImplicit false
namespace ABCFlow.CanonicalProjectedEvent
open Set

structure Model (e : Fin 9) (B : SectionLegWindow e) (S : Set Plane) where
  square : S ⊆ HSet.square
  initialTime : ℚ
  step : QuadraticTangentStepCertificate
  checked : step.check = true
  left : B.window.left = (initialTime : ℝ)
  right : B.window.right = (initialTime : ℝ) + step.position.base.position.time
  winding : ℤ
  winding_eq : B.offset 2 = winding
  represents : ∀ v ∈ S, ∃ ξ : Fin 2 → ℝ, ∀ j, step.input.Represents ξ
    (coverFlow (initialTime : ℝ) ((Geometry.rectangles (Geometry.source e)).chart v)) j
    (flowDerivative (initialTime : ℝ) ((Geometry.rectangles (Geometry.source e)).chart v)
      (SectionLegWindow.sourceDirection e j))
  fieldBox : JetChecker.Box
  field_mem : ∀ v ∈ S, ∀ t ∈ Icc B.window.left B.window.right, ∀ i,
    field (coverFlow t ((Geometry.rectangles (Geometry.source e)).chart v)) i ∈ fieldBox i
  positive : 0 < (fieldBox 2).lo

variable {e : Fin 9} {B : SectionLegWindow e} {S : Set Plane}

def Model.position (M : Model e B S) (tilt : Fin 3 → ℚ) (i : Fin 3) : RationalInterval :=
  if i = 2 then sectionLevelBox M.winding else
    ((TightNominalBox.fullRowBox M.step.input.position (EventPositionBox.row i (tilt i))).add
      ((QuadraticStepCertificate.rowBox (EventPositionBox.row i (tilt i)) M.fieldBox).mul
        ⟨0, M.step.position.base.position.time⟩)).add
      ((RationalInterval.point (tilt i)).mul (sectionLevelBox M.winding))

theorem Model.position_mem (M : Model e B S) (tilt : Fin 3 → ℚ)
    {v : Plane} (hv : v ∈ S) (i : Fin 3) :
    B.point ⟨v, M.square hv⟩ i ∈ M.position tilt i := by
  let u : HSet.square := ⟨v, M.square hv⟩
  have hz : B.point u 2 = sectionLevel M.winding := by
    rw [← M.winding_eq]
    exact (B.window.hitPoint_level (B.input u)).trans B.level_eq
  by_cases hi : i = 2
  · subst i
    simpa [Model.position, u, hz] using sectionLevel_mem M.winding
  let x := (Geometry.rectangles (Geometry.source e)).chart v
  let L := rationalRow (EventPositionBox.row i (tilt i))
  have ht : B.time u ∈ Icc B.window.left B.window.right := B.window.hitTime_mem (B.input u)
  have hc : (M.initialTime : ℝ) ∈ Icc B.window.left B.window.right := by
    rw [M.left]
    exact ⟨le_rfl, (M.left ▸ ht.1).trans ht.2⟩
  have hV : B.time u - (M.initialTime : ℝ) ∈
      (⟨0, M.step.position.base.position.time⟩ : RationalInterval) := by
    have htl := ht.1
    have htr := ht.2
    rw [M.left] at htl
    rw [M.right] at htr
    change ((0 : ℚ) : ℝ) ≤ B.time u - (M.initialTime : ℝ) ∧
      B.time u - (M.initialTime : ℝ) ≤ (M.step.position.base.position.time : ℝ)
    push_cast
    constructor <;> linarith
  have hf (t : ℝ) : HasDerivAt (fun s => L (coverFlow s x))
      (L (field (coverFlow t x))) t :=
    L.hasFDerivAt.comp_hasDerivAt t (coverFlow_hasDerivAt x t)
  obtain ⟨ξ, hrep⟩ := M.represents v hv
  have hC := TightNominalBox.fullRowBox_mem (hrep 0).1
    (EventPositionBox.row i (tilt i))
  have hF (t : ℝ) (ht' : t ∈ Icc B.window.left B.window.right) :
      L (field (coverFlow t x)) ∈
        QuadraticStepCertificate.rowBox (EventPositionBox.row i (tilt i)) M.fieldBox :=
    QuadraticStepCertificate.rowBox_mem _ (M.field_mem v hv t ht')
  have hmean := RationalInterval.scalar_meanValue_mem (convex_Icc _ _)
    (fun t _ => (hf t).hasDerivWithinAt) hc ht hC hF hV
  have hsum := RationalInterval.add_mem hmean
    (RationalInterval.mul_mem (RationalInterval.mem_point (tilt i)) (sectionLevel_mem M.winding))
  have he : L (coverFlow (B.time u) x) + (tilt i : ℝ) * sectionLevel M.winding = B.point u i := by
    change rationalRow (EventPositionBox.row i (tilt i)) (B.point u) + _ = _
    rw [EventPositionBox.row_apply, hz]
    ring
  rw [he] at hsum
  simpa only [Model.position, if_neg hi] using hsum

def Model.projectedTube (M : Model e B S) (a s : RationalVector) (j : Fin 2) : RationalInterval :=
  ScalarTangentTube.tube M.step j a s
    (QuadraticStepCertificate.rowBox s (M.step.inputBox j))

theorem Model.projectedTube_mem (M : Model e B S) (a s : RationalVector)
    {v : Plane} (hv : v ∈ S) (j : Fin 2) {t : ℝ}
    (ht : t ∈ Icc B.window.left B.window.right) :
    rationalRow a (flowDerivative t ((Geometry.rectangles (Geometry.source e)).chart v)
      (SectionLegWindow.sourceDirection e j)) ∈ M.projectedTube a s j := by
  let x := (Geometry.rectangles (Geometry.source e)).chart v
  let w := SectionLegWindow.sourceDirection e j
  obtain ⟨ξ, hrep⟩ := M.represents v hv
  have carries : ScalarTangentStep.Carries M.step.input s
      (QuadraticStepCertificate.rowBox s (M.step.inputBox j)) ξ
      (coverFlow (M.initialTime : ℝ) x) j (flowDerivative (M.initialTime : ℝ) x w) := by
    obtain ⟨hP, ζ, hζ, hw⟩ := hrep j
    exact ⟨hP, ζ, hζ, hw, QuadraticStepCertificate.rowBox_mem s hζ⟩
  have hlocal : t - (M.initialTime : ℝ) ∈ Icc 0 (M.step.position.base.position.time : ℝ) := by
    rw [M.left, M.right] at ht
    constructor <;> linarith [ht.1, ht.2]
  have hh := ScalarTangentTube.tube_sound M.step M.checked carries hlocal a
  have hd : flowDerivative (t - (M.initialTime : ℝ)) (coverFlow (M.initialTime : ℝ) x)
      (flowDerivative (M.initialTime : ℝ) x w) = flowDerivative t x w := by
    rw [← ContinuousLinearMap.comp_apply, ← flowDerivative_add, sub_add_cancel]
  simpa only [hd, Model.projectedTube, x, w] using hh

def Model.entry (M : Model e B S) (n : ℕ) (positionTilt : Fin 3 → ℚ)
    (rowTilt : Fin 2 → ℚ) (terminal : Fin 2 → RationalVector)
    (k : Fin 2 → ℤ) (reflect : Fin 2 → Bool) (i j : Fin 2) : RationalInterval :=
  let q := RectangleSources.tiltedCoordinateRow (Geometry.target e) i (rowTilt i)
  EventInterval.correctedRow (M.projectedTube q (terminal i) j) (M.step.tubeBox j 2)
    (CorrelatedSectionFieldRange.row n q (M.position positionTilt) k reflect) (M.fieldBox 2)

theorem Model.entry_mem (M : Model e B S) (n : ℕ) (positionTilt : Fin 3 → ℚ)
    (rowTilt : Fin 2 → ℚ) (terminal : Fin 2 → RationalVector)
    (k : Fin 2 → ℤ) (reflect : Fin 2 → Bool) {v : Plane} (hv : v ∈ S) (i j : Fin 2) :
    B.mapDerivative v (HSet.coordinateDirection j) i ∈
      M.entry n positionTilt rowTilt terminal k reflect i j := by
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
    exact M.projectedTube_mem _ (terminal i) hv j ht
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
