/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMShortFlowBox
import ABCFlow.KAMPhysicalSection
import ABCFlow.LocalChartPositiveArea

/-! Compact positive-volume short physical flowout of a positive-area section
set inside one common box. The quotient uses native unnormalized torus volume. -/
set_option autoImplicit false
noncomputable section
open Set MeasureTheory
open scoped Topology
namespace ABCFlow.KAM

def sectionSlab (δ : ℝ) (E : Set Plane) : Set Space :=
  (Fin.consEquivL ℝ (fun _ : Fin 3 => ℝ)) '' (Icc (-δ) δ ×ˢ E)

def physicalShortImage (c : Core) (δ : ℝ) (E : Set Plane) : Set Torus :=
  (fun q => project (Real.pi • flowout c q)) '' sectionSlab δ E

theorem sectionSlab_mem {δ : ℝ} {E : Set Plane} {q : Space} (hq : q ∈ sectionSlab δ E) :
    q 0 ∈ Icc (-δ) δ ∧ sectionPair q ∈ E := by
  obtain ⟨p,hp,rfl⟩ := hq
  change (Fin.cons p.1 p.2 : Space) 0 ∈ Icc (-δ) δ ∧ sectionPair (Fin.cons p.1 p.2) ∈ E
  simpa only [Fin.cons_zero,sectionPair_cons] using (show p.1 ∈ Icc (-δ) δ ∧ p.2 ∈ E from hp)

theorem sectionSlab_compact (δ : ℝ) {E : Set Plane} (hE : IsCompact E) :
    IsCompact (sectionSlab δ E) :=
  (isCompact_Icc.prod hE).image (Fin.consEquivL ℝ (fun _ : Fin 3 => ℝ)).continuous

theorem sectionSlab_volume_pos {δ : ℝ} (hδ : 0 < δ) {E : Set Plane} (hE : 0 < volume E) :
    0 < volume (sectionSlab δ E) := by
  letI : Measure.IsAddHaarMeasure (volume : Measure (ℝ × Plane)) :=
    Measure.prod.instIsAddHaarMeasure (volume : Measure ℝ) (volume : Measure Plane)
  have hp : 0 < (volume : Measure (ℝ × Plane)) (Icc (-δ) δ ×ˢ E) := by
    change 0 < (volume.prod volume) (Icc (-δ) δ ×ˢ E)
    rw [Measure.prod_prod,Real.volume_Icc]
    exact ENNReal.mul_pos (ENNReal.ofReal_pos.mpr (by linarith)).ne' hE.ne'
  exact LocalChart.positive_image_continuousLinearEquiv
    (volume : Measure (ℝ × Plane)) (volume : Measure Space)
    (Fin.consEquivL ℝ (fun _ : Fin 3 => ℝ)) hp

theorem physical_flowout_project (c : Core) (q : Space) :
    project (Real.pi • flowout c q)=torusFlow (q 0) (physicalSection c (sectionPair q)) := by
  simp only [flowout,pi_smul_scaledFlow,physicalSection,torusFlow_project]

theorem physicalShortImage_compact (c : Core) (δ : ℝ) {E : Set Plane} (hE : IsCompact E) :
    IsCompact (physicalShortImage c δ E) := by
  have hf : Continuous (flowout c) := continuous_iff_continuousAt.mpr
    (fun q => (flowout_analyticAt c q).continuousAt)
  exact (sectionSlab_compact δ hE).image (project_continuous.comp (hf.const_smul Real.pi))

theorem ShortFlowBox.positive_volume {c : Core} {m : Plane} (B : ShortFlowBox c m)
    {E : Set Plane} (hE : IsCompact E) (hEU : E ⊆ B.domain) (hpos : 0 < volume E) :
    0 < (volume : Measure Torus) (physicalShortImage c B.duration E) := by
  let Z := sectionSlab B.duration E
  have hZ : IsCompact Z := sectionSlab_compact B.duration hE
  have hZpos : 0 < volume Z := sectionSlab_volume_pos B.duration_pos hpos
  have hsub : Z ⊆ {q | q 0 ∈ Icc (-B.duration) B.duration ∧ sectionPair q ∈ B.domain} :=
    fun q hq => ⟨(sectionSlab_mem hq).1,hEU (sectionSlab_mem hq).2⟩
  have hflux := volume_flowout_lower_bound c hZ.measurableSet (B.injective.mono hsub)
    B.densityFloor B.densityFloor_pos.le (fun q hq => B.density_bound _ (hsub hq).2)
  have hv : 0 < volume (flowout c '' Z) :=
    (ENNReal.mul_pos (ENNReal.ofReal_pos.mpr B.densityFloor_pos).ne' hZpos.ne').trans_le hflux
  let A : Set Space := (fun x : Space => Real.pi • x) '' (flowout c '' Z)
  have hApos : 0 < volume A := by
    apply LocalChart.positive_image_of_differentiable_leftInverse volume
      (I := fun x : Space => Real.pi⁻¹ • x) hv
    · exact (differentiable_id.const_smul Real.pi⁻¹).differentiableOn
    · intro x hx
      simp only [smul_smul,inv_mul_cancel₀ Real.pi_ne_zero,one_smul]
  have hf : Continuous (flowout c) := continuous_iff_continuousAt.mpr
    (fun q => (flowout_analyticAt c q).continuousAt)
  have hAc : IsCompact A := (hZ.image hf).image
    ((continuous_id : Continuous (fun x : Space => x)).const_smul Real.pi)
  have hAcube : A ⊆ fundamentalCube B.cubeOrigin := by
    rintro x ⟨v,⟨q,hq,rfl⟩,rfl⟩
    exact B.cube_bound q (hsub hq).1 (hsub hq).2
  have hp := positive_project_image hAc.measurableSet hAcube hApos
  simpa only [A,Z,physicalShortImage,image_image,Function.comp_def] using hp

end ABCFlow.KAM
