/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.AnalyticImmersionChart
import ABCFlow.KAMLocalDeckSheet

/-! Relatively open physical surface patches with analytic cover coordinates.
The equalities identify the whole tube in the chosen sheet, not just a branch. -/
set_option autoImplicit false
noncomputable section
open Set Filter Topology
open scoped Topology
namespace ABCFlow

structure ProjectedAnalyticPatch (F : (ℝ × ℝ) → Space) (T : Set Torus) (p : ℝ × ℝ) where
  source : Set (ℝ × ℝ)
  sheet : Set Space
  target : Set Torus
  inverse : Space → (ℝ × ℝ)
  source_open : IsOpen source
  source_mem : p ∈ source
  sheet_open : IsOpen sheet
  sheet_mem : F p ∈ sheet
  target_open : IsOpen target
  target_mem : project (F p) ∈ target
  projection_inj : InjOn project sheet
  analytic_param : AnalyticOnNhd ℝ F source
  analytic_inverse : AnalyticOnNhd ℝ inverse sheet
  mapsTo : MapsTo F source sheet
  left_inverse : ∀ x ∈ source, inverse (F x)=x
  projected_embedding : IsEmbedding (fun x : source => project (F x))
  projected_image : (project ∘ F) '' source=target ∩ T
  lifted_image : F '' source=sheet ∩ project ⁻¹' (target ∩ T)

theorem projection_sheet_openEmbedding {W : Set Space} (hW : IsOpen W)
    (hi : InjOn project W) : IsOpenEmbedding (fun x : W => project x) :=
  IsOpenEmbedding.of_continuous_injective_isOpenMap
    (project_continuous.comp continuous_subtype_val)
    (fun x y h => Subtype.ext (hi x.property y.property h))
    (project_openQuotient.isOpenMap.comp hW.isOpenMap_subtype_val)

theorem projected_analytic_patch_exists (F : (ℝ × ℝ) → Space) (T : Set Torus) (p : ℝ × ℝ)
    (hF : AnalyticAt ℝ F p) (hi : Function.Injective (fderiv ℝ F p))
    (hc : Continuous (project ∘ F)) (hm : ∀ x, project (F x) ∈ T)
    (hcover : ∀ O ∈ 𝓝 p, ∃ V ∈ 𝓝 (project (F p)), V ∩ T ⊆ (project ∘ F) '' O) :
    Nonempty (ProjectedAnalyticPatch F T p) := by
  obtain ⟨U,V,L,hU,hpU,hV,hpV,hUV,haF,haL,hleft,hemb⟩ := analytic_surface_patch F p hF hi
  obtain ⟨W₀,hW₀,hpW₀,hinj₀⟩ := exists_project_injective_open_nhds (F p)
  let W := W₀ ∩ V
  have hW : IsOpen W := hW₀.inter hV
  have hpW : F p ∈ W := ⟨hpW₀,hpV⟩
  have hinj : InjOn project W := hinj₀.mono inter_subset_left
  have hn : ∀ᶠ x in 𝓝 p, x ∈ U ∧ F x ∈ W := by
    filter_upwards [hU.mem_nhds hpU,hF.continuousAt.eventually_mem (hW.mem_nhds hpW)]
      with x hx hxW
    exact ⟨hx,hxW⟩
  obtain ⟨B₀,hB₀,hB₀o,hpB₀⟩ := eventually_nhds_iff.mp hn
  obtain ⟨Vt,hVt,hcov⟩ := hcover B₀ (hB₀o.mem_nhds hpB₀)
  obtain ⟨Q,hQVt,hQo,hpQ⟩ := mem_nhds_iff.mp hVt
  let B := B₀ ∩ (project ∘ F) ⁻¹' Q
  have hB : IsOpen B := hB₀o.inter (hQo.preimage hc)
  have hpB : p ∈ B := ⟨hpB₀,hpQ⟩
  have hBU : B ⊆ U := fun x hx => (hB₀ x hx.1).1
  have hBW : MapsTo F B W := fun x hx => (hB₀ x hx.1).2
  have hproject : (project ∘ F) '' B=Q ∩ T := by
    ext y
    constructor
    · rintro ⟨x,hx,rfl⟩
      exact ⟨hx.2,hm x⟩
    · intro hy
      obtain ⟨x,hx,he⟩ := hcov ⟨hQVt hy.1,hy.2⟩
      exact ⟨x,⟨hx,by change (project ∘ F) x ∈ Q; rw [he]; exact hy.1⟩,he⟩
  have hlift : F '' B=W ∩ project ⁻¹' (Q ∩ T) := by
    ext z
    constructor
    · rintro ⟨x,hx,rfl⟩
      exact ⟨hBW hx,hproject ▸ mem_image_of_mem (project ∘ F) hx⟩
    · intro hz
      obtain ⟨x,hx,he⟩ := hproject.symm ▸ hz.2
      exact ⟨x,hx,hinj (hBW hx) hz.1 he⟩
  have hfemb : IsEmbedding (fun x : B => F x) :=
    hemb.comp (IsEmbedding.inclusion hBU)
  have hpemb : IsEmbedding (fun x : B => project (F x)) :=
    (projection_sheet_openEmbedding hW hinj).isEmbedding.comp
      (hfemb.codRestrict W (fun x => hBW x.property))
  exact ⟨⟨B,W,Q,L,hB,hpB,hW,hpW,hQo,hpQ,hinj,haF.mono hBU,
    haL.mono inter_subset_right,hBW,fun x hx => hleft x (hBU hx),hpemb,hproject,hlift⟩⟩

theorem ProjectedAnalyticPatch.relative_image_open {F : (ℝ × ℝ) → Space}
    {T : Set Torus} {p : ℝ × ℝ} (P : ProjectedAnalyticPatch F T p) :
    IsOpen {y : T | y.val ∈ (project ∘ F) '' P.source} := by
  have he : {y : T | y.val ∈ (project ∘ F) '' P.source}=
      (Subtype.val : T → Torus) ⁻¹' P.target := by
    ext y
    simp only [P.projected_image,mem_setOf_eq,mem_inter_iff,mem_preimage,y.property,and_true]
  rw [he]
  exact P.target_open.preimage continuous_subtype_val

end ABCFlow
