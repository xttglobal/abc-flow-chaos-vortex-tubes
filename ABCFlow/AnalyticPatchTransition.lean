/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.ProjectedAnalyticPatch

/-! Analytic transitions on the same lifted physical surface. The right-inverse
identity is derived only on the exact lifted patch image, never on ambient space. -/
set_option autoImplicit false
noncomputable section
open Set Filter
open scoped Topology
namespace ABCFlow.ProjectedAnalyticPatch
variable {F G : (ℝ × ℝ) → Space} {S : Set Torus} {a b : ℝ × ℝ}
variable (P : ProjectedAnalyticPatch F S a) (Q : ProjectedAnalyticPatch G S b)

def recenter (x : ℝ × ℝ) (hx : x ∈ P.source) : ProjectedAnalyticPatch F S x where
  source := P.source
  sheet := P.sheet
  target := P.target
  inverse := P.inverse
  source_open := P.source_open
  source_mem := hx
  sheet_open := P.sheet_open
  sheet_mem := P.mapsTo hx
  target_open := P.target_open
  target_mem := (P.projected_image ▸ mem_image_of_mem (project ∘ F) hx).1
  projection_inj := P.projection_inj
  analytic_param := P.analytic_param
  analytic_inverse := P.analytic_inverse
  mapsTo := P.mapsTo
  left_inverse := P.left_inverse
  projected_embedding := P.projected_embedding
  projected_image := P.projected_image
  lifted_image := P.lifted_image

theorem inverse_on_lifted_image {z : Space} (hz : z ∈ Q.sheet)
    (ht : project z ∈ Q.target ∩ S) :
    Q.inverse z ∈ Q.source ∧ G (Q.inverse z)=z := by
  have him : z ∈ G '' Q.source := Q.lifted_image.symm ▸ (show z ∈ Q.sheet ∩ project ⁻¹' (Q.target ∩ S) from ⟨hz,ht⟩)
  obtain ⟨y,hy,rfl⟩ := him
  rw [Q.left_inverse y hy]
  exact ⟨hy,rfl⟩

def transition (k : Fin 3 → ℤ) (x : ℝ × ℝ) : ℝ × ℝ := Q.inverse (F x+deck k)

include P in
theorem transition_analyticAt (k : Fin 3 → ℤ) (hdeck : G b=F a+deck k) :
    AnalyticAt ℝ (Q.transition (F := F) k) a :=
  (Q.analytic_inverse _ Q.sheet_mem).comp_of_eq
    ((P.analytic_param a P.source_mem).add analyticAt_const) hdeck.symm

theorem transition_center (k : Fin 3 → ℤ) (hdeck : G b=F a+deck k) :
    Q.transition (F := F) k a=b := by
  rw [transition,← hdeck]
  exact Q.left_inverse b Q.source_mem

include P in
theorem transition_germ (k : Fin 3 → ℤ) (hdeck : G b=F a+deck k) :
    ∀ᶠ x in 𝓝 a,
      Q.transition (F := F) k x ∈ Q.source ∧
      G (Q.transition (F := F) k x)=F x+deck k ∧
      ∀ y ∈ Q.source, project (F x)=project (G y) → y=Q.transition (F := F) k x := by
  have hF := (P.analytic_param a P.source_mem).continuousAt
  have hsheet : ∀ᶠ x in 𝓝 a, F x+deck k ∈ Q.sheet :=
    (hF.add continuousAt_const).eventually_mem (by
      change Q.sheet ∈ 𝓝 (F a+deck k)
      rw [← hdeck]
      exact Q.sheet_open.mem_nhds Q.sheet_mem)
  have hbase : project (F a)=project (G b) := by rw [hdeck,project_deck]
  have ht : ∀ᶠ x in 𝓝 a, project (F x) ∈ Q.target :=
    (project_continuous.continuousAt.comp hF).eventually_mem
      (by change Q.target ∈ 𝓝 (project (F a)); rw [hbase]; exact Q.target_open.mem_nhds Q.target_mem)
  filter_upwards [P.source_open.mem_nhds P.source_mem,hsheet,ht] with x hx hxsheet hxt
  have hS : project (F x) ∈ S :=
    (P.projected_image ▸ mem_image_of_mem (project ∘ F) hx).2
  have hinv := Q.inverse_on_lifted_image hxsheet (by rw [project_deck]; exact ⟨hxt,hS⟩)
  refine ⟨hinv.1,hinv.2,?_⟩
  intro y hy he
  have hproj : project (G y)=project (G (Q.transition (F := F) k x)) := by
    change project (G y)=project (G (Q.inverse (F x+deck k)))
    rw [hinv.2,project_deck]
    exact he.symm
  have hGy : G y=G (Q.transition (F := F) k x) :=
    Q.projection_inj (Q.mapsTo hy) (Q.mapsTo hinv.1) hproj
  calc
    y = Q.inverse (G y) := (Q.left_inverse y hy).symm
    _ = Q.inverse (G (Q.transition (F := F) k x)) := congrArg Q.inverse hGy
    _ = Q.transition (F := F) k x := Q.left_inverse _ hinv.1

theorem transition_inverse_germ (k : Fin 3 → ℤ) (hdeck : G b=F a+deck k) :
    AnalyticAt ℝ (fun y => P.inverse (G y-deck k)) b ∧
      ∀ᶠ x in 𝓝 a, P.inverse (G (Q.transition (F := F) k x)-deck k)=x := by
  have he : G b-deck k=F a := by rw [hdeck,add_sub_cancel_right]
  refine ⟨(P.analytic_inverse _ P.sheet_mem).comp_of_eq
    ((Q.analytic_param b Q.source_mem).sub analyticAt_const) he,?_⟩
  filter_upwards [P.source_open.mem_nhds P.source_mem,P.transition_germ Q k hdeck] with x hx htrans
  rw [htrans.2.1,add_sub_cancel_right]
  exact P.left_inverse x hx

theorem transitions_two_sided (hoverlap : project (F a)=project (G b)) :
    ∃ k : Fin 3 → ℤ, G b=F a+deck k ∧
      AnalyticAt ℝ (Q.transition (F := F) k) a ∧
      AnalyticAt ℝ (P.transition (F := G) (-k)) b ∧
      Q.transition (F := F) k a=b ∧ P.transition (F := G) (-k) b=a ∧
      (∀ᶠ x in 𝓝 a, P.transition (F := G) (-k) (Q.transition (F := F) k x)=x) ∧
      (∀ᶠ y in 𝓝 b, Q.transition (F := F) k (P.transition (F := G) (-k) y)=y) := by
  obtain ⟨k,hdeck⟩ := (project_eq_iff (F a) (G b)).mp hoverlap
  have hn : deck (-k)=-deck k := by ext i; simp [deck]
  have hrev : F a=G b+deck (-k) := by rw [hdeck,hn,add_neg_cancel_right]
  refine ⟨k,hdeck,P.transition_analyticAt Q k hdeck,Q.transition_analyticAt P (-k) hrev,
    Q.transition_center k hdeck,P.transition_center (-k) hrev,?_,?_⟩
  · simpa only [transition,hn,sub_eq_add_neg] using (P.transition_inverse_germ Q k hdeck).2
  · simpa only [transition,hn,sub_neg_eq_add] using (Q.transition_inverse_germ P (-k) hrev).2

theorem transitions_at_overlap (x y : ℝ × ℝ) (hx : x ∈ P.source) (hy : y ∈ Q.source)
    (hoverlap : project (F x)=project (G y)) :
    ∃ k : Fin 3 → ℤ, G y=F x+deck k ∧
      AnalyticAt ℝ (Q.transition (F := F) k) x ∧
      AnalyticAt ℝ (P.transition (F := G) (-k)) y ∧
      Q.transition (F := F) k x=y ∧ P.transition (F := G) (-k) y=x ∧
      (∀ᶠ u in 𝓝 x, P.transition (F := G) (-k) (Q.transition (F := F) k u)=u) ∧
      (∀ᶠ v in 𝓝 y, Q.transition (F := F) k (P.transition (F := G) (-k) v)=v) :=
  (P.recenter x hx).transitions_two_sided (Q.recenter y hy) hoverlap

end ABCFlow.ProjectedAnalyticPatch
