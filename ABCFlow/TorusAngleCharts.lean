/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.RotationRoofFlowoutCoordinates
import Mathlib.Topology.OpenPartialHomeomorph.Constructions
import Mathlib.Topology.Instances.ZMultiples

/-! A covering product-angle atlas with analytic transition germs.
Angles are radians in Circle and turns in AddCircle one. -/
set_option autoImplicit false
noncomputable section
open Set Filter
open scoped Topology
namespace ABCFlow

def circleAngleChart (a : ℝ) : OpenPartialHomeomorph ℝ Circle := by
  letI : Fact (0 < (2*Real.pi : ℝ)) := ⟨mul_pos (by norm_num) Real.pi_pos⟩
  exact (AddCircle.openPartialHomeomorphCoe (2*Real.pi) a).trans
    AddCircle.homeomorphCircle'.toOpenPartialHomeomorph

def turnChart (b : ℝ) : OpenPartialHomeomorph ℝ (AddCircle (1 : ℝ)) :=
  AddCircle.openPartialHomeomorphCoe (1 : ℝ) b

def angleChart (a : ℝ × ℝ) :
    OpenPartialHomeomorph (ℝ × ℝ) (Circle × AddCircle (1 : ℝ)) :=
  (circleAngleChart a.1).prod (turnChart a.2)

theorem angleChart_apply (a x : ℝ × ℝ) : angleChart a x=angleProjection x := by
  apply Prod.ext
  · exact AddCircle.homeomorphCircle'_apply_mk x.1
  · rfl

theorem angleChart_source (a : ℝ × ℝ) :
    (angleChart a).source=Ioo a.1 (a.1+2*Real.pi) ×ˢ Ioo a.2 (a.2+1) := by
  ext x
  change ((x.1 ∈ Ioo a.1 (a.1+2*Real.pi) ∧
    (x.1 : AddCircle (2*Real.pi)) ∈ (Set.univ : Set (AddCircle (2*Real.pi)))) ∧
    x.2 ∈ Ioo a.2 (a.2+1)) ↔ _
  simp only [mem_univ,and_true,mem_prod]

theorem angleChart_center_mem (p : ℝ × ℝ) :
    p ∈ (angleChart (p.1-Real.pi,p.2-1/2)).source := by
  rw [angleChart_source]
  constructor <;> constructor <;> dsimp <;> linarith [Real.pi_pos]

theorem angleProjection_surjective : Function.Surjective angleProjection := by
  rintro ⟨w,a⟩
  obtain ⟨u,hu⟩ := Circle.exp_surjective w
  refine ⟨(u,AddCircle.equivIco (1 : ℝ) 0 a),?_⟩
  apply Prod.ext
  · exact hu
  · exact AddCircle.coe_equivIco

theorem angleCharts_cover (y : Circle × AddCircle (1 : ℝ)) :
    ∃ a : ℝ × ℝ, y ∈ (angleChart a).target := by
  obtain ⟨p,rfl⟩ := angleProjection_surjective y
  refine ⟨(p.1-Real.pi,p.2-1/2),?_⟩
  rw [← angleChart_apply (p.1-Real.pi,p.2-1/2) p]
  exact (angleChart _).map_source (angleChart_center_mem p)

def angleDeck (k : ℤ × ℤ) : ℝ × ℝ := ((k.1 : ℝ)*(2*Real.pi),(k.2 : ℝ))

theorem angleProjection_add_deck (x : ℝ × ℝ) (k : ℤ × ℤ) :
    angleProjection (x+angleDeck k)=angleProjection x := by
  apply Prod.ext
  · change Circle.exp (x.1+(k.1 : ℝ)*(2*Real.pi))=Circle.exp x.1
    rw [Circle.exp_add,Circle.exp_int_mul_two_pi,mul_one]
  · change ((x.2+(k.2 : ℝ) : ℝ) : AddCircle (1 : ℝ))=(x.2 : AddCircle (1 : ℝ))
    have hk : ((k.2 : ℝ) : AddCircle (1 : ℝ))=0 :=
      (AddCircle.coe_eq_zero_iff (1 : ℝ)).mpr ⟨k.2,by simp [zsmul_eq_mul]⟩
    rw [AddCircle.coe_add,hk,add_zero]

theorem angleProjection_eq_iff (x y : ℝ × ℝ) :
    angleProjection x=angleProjection y ↔ ∃ k : ℤ × ℤ, x=y+angleDeck k := by
  constructor
  · intro he
    obtain ⟨n,hn⟩ := Circle.exp_eq_exp.mp (congrArg Prod.fst he)
    have hv : (x.2 : AddCircle (1 : ℝ))=(y.2 : AddCircle (1 : ℝ)) := congrArg Prod.snd he
    obtain ⟨m,hm⟩ := (AddCircle.coe_eq_zero_iff (1 : ℝ)).mp
      (show ((x.2-y.2 : ℝ) : AddCircle (1 : ℝ))=0 by rw [AddCircle.coe_sub,hv,sub_self])
    have hm' : (m : ℝ)=x.2-y.2 := by simpa only [zsmul_eq_mul,mul_one] using hm
    refine ⟨(n,m),Prod.ext hn ?_⟩
    change x.2=y.2+(m : ℝ)
    linarith
  · rintro ⟨k,rfl⟩
    exact angleProjection_add_deck y k

theorem angle_transition_germ
    (e₁ e₂ : OpenPartialHomeomorph (ℝ × ℝ) (Circle × AddCircle (1 : ℝ)))
    (he₁ : ∀ x, e₁ x=angleProjection x) (he₂ : ∀ x, e₂ x=angleProjection x)
    {p : ℝ × ℝ} (ht : e₁ p ∈ e₂.target) :
    ∃ k : ℤ × ℤ, e₂.symm (e₁ p)=p+angleDeck k ∧
      (fun x => e₂.symm (e₁ x)) =ᶠ[𝓝 p] (fun x => x+angleDeck k) := by
  have hq := e₂.map_target ht
  have hproj : angleProjection (e₂.symm (e₁ p))=angleProjection p := by
    rw [← he₂, e₂.right_inv ht,he₁]
  obtain ⟨k,hk⟩ := (angleProjection_eq_iff _ _).mp hproj
  refine ⟨k,hk,?_⟩
  have hnear : ∀ᶠ x in 𝓝 p, x+angleDeck k ∈ e₂.source :=
    (continuousAt_id.add continuousAt_const).eventually_mem (by
      change e₂.source ∈ 𝓝 (p+angleDeck k)
      rw [← hk]
      exact e₂.open_source.mem_nhds hq)
  filter_upwards [hnear] with x hx
  calc
    e₂.symm (e₁ x)=e₂.symm (e₂ (x+angleDeck k)) := by
      rw [he₁,he₂,angleProjection_add_deck]
    _ = x+angleDeck k := e₂.left_inv hx

theorem angleChart_transition_analytic (a b p : ℝ × ℝ)
    (ht : angleChart a p ∈ (angleChart b).target) :
    AnalyticAt ℝ (fun x => (angleChart b).symm (angleChart a x)) p := by
  obtain ⟨k,_,hg⟩ := angle_transition_germ (angleChart a) (angleChart b)
    (angleChart_apply a) (angleChart_apply b) ht
  exact (analyticAt_id.add analyticAt_const).congr hg.symm

end ABCFlow

