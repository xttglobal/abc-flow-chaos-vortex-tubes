/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.NearIdentityPrefix

/-! Prefix-only graph construction and two-domain zero transport. The same
original planar map supplies intersection; no future correction is assumed. -/
set_option autoImplicit false
noncomputable section
open scoped NNReal BigOperators

namespace ABCFlow.NearIdentity
open Moser RealPair

theorem prefix_increment {E : Type*} [NormedAddCommGroup E]
    {H : ℕ → E → E} {S : ℕ → Set E} {κ : ℕ → ℝ≥0} {B : ℝ} (n : ℕ)
    (hL : ∀ j<n, LipschitzOnWith (κ j) (H j) (S (j+1)))
    (hmap : ∀ j<n, Set.MapsTo (perturb (H j)) (S (j+1)) (S j))
    (hH : ∀ p∈S (n+1), ‖H n p‖≤B)
    (hsub : S (n+1)⊆S n)
    (hnew : Set.MapsTo (perturb (H n)) (S (n+1)) (S n))
    {p : E} (hp : p∈S (n+1)) :
    ‖perturb (accumulated H (n+1)) p-perturb (accumulated H n) p‖≤
      (1+(lipBudget κ n : ℝ))*B :=
  compose_increment (prefix_lipschitz n hL hmap) hH hsub hnew hp

theorem prefix_horizontal_graph {H : ℕ → (ℂ × ℂ) → ℂ × ℂ}
    {t b : ℕ → ℝ} {c : ℝ} {κ : ℕ → ℝ≥0} {Bu Bv : ℕ → ℝ} (n : ℕ)
    (hL : ∀ j<n, LipschitzOnWith (κ j) (H j) (polydomain (t (j+1)) (b (j+1)) (c : ℂ)))
    (hmap : ∀ j<n, Set.MapsTo (perturb (H j))
      (polydomain (t (j+1)) (b (j+1)) (c : ℂ)) (polydomain (t j) (b j) (c : ℂ)))
    (hper : ∀ j<n, ∀ p∈polydomain (t (j+1)) (b (j+1)) (c : ℂ),
      H j (translate (2*Real.pi) p)=H j p)
    (hb : ∀ j<n, ∀ p∈polydomain (t (j+1)) (b (j+1)) (c : ℂ),
      ‖(H j p).1‖≤Bu j ∧ ‖(H j p).2‖≤Bv j)
    (hκ : lipBudget κ n<1) (ht : 0<t n)
    {y : ℝ} (hy : (y : ℂ)∈Metric.ball (c : ℂ) (b n)) :
    ∃ ρ : Circle → ℝ, Continuous ρ ∧
      (∀ w, y-(∑ i∈Finset.range n, Bv i)≤ρ w ∧ ρ w≤y+(∑ i∈Finset.range n, Bv i)) ∧
      Set.range (fun x : ℝ => polarReal (perturb (accumulated H n) ((x : ℂ),(y : ℂ))))=
        RadialGeometry.graph ρ :=
  horizontal_graph
    (prefix_lipschitz (S := fun j => polydomain (t j) (b j) (c : ℂ)) n hL hmap) hκ
    (fun p hp => prefix_deck (S := fun j => polydomain (t j) (b j) (c : ℂ)) n hper hmap p hp)
    (fun p hp => prefix_component_bounds (S := fun j => polydomain (t j) (b j) (c : ℂ)) n hb hmap p hp) ht hy

theorem prefix_two_domain_chart_zero {H M : ℕ → (ℂ × ℂ) → ℂ × ℂ}
    {C D : ℕ → Set (ℂ × ℂ)} {K : ℂ → ℂ} {y : ℝ} (n : ℕ)
    (hsub : ∀ j≤n, D j⊆C j)
    (hmapC : ∀ j<n, Set.MapsTo (perturb (H j)) (C (j+1)) (C j))
    (hmapD : ∀ j<n, Set.MapsTo (perturb (H j)) (D (j+1)) (D j))
    (hrealC : ∀ j<n, ∀ p∈C (j+1), imagPart p=0 → imagPart (H j p)=0)
    (hinjC : ∀ j<n, Set.InjOn (perturb (H j)) (C (j+1)))
    (hperC : ∀ j<n, ∀ k : ℤ, ∀ p∈C (j+1), H j (translate ((k : ℝ)*(2*Real.pi)) p)=H j p)
    (hstartD : ∀ p∈D 0, imagPart p=0 → polarReal (M 0 p)=K (polarReal p))
    (hconjD : ∀ j<n, ∀ p∈D (j+1), imagPart p=0 →
      perturb (H j) (M (j+1) p)=M j (perturb (H j) p))
    (hDC : ∀ k : ℤ, Set.MapsTo (translate ((k : ℝ)*(2*Real.pi))) (C n) (C n))
    (hposC : ∀ p∈C n, imagPart p=0 → 0<(perturb (accumulated H n) p).2.re)
    (hcurveD : ∀ x : ℝ, ((x : ℂ),(y : ℂ))∈D n)
    (hMC : ∀ x : ℝ, M n ((x : ℂ),(y : ℂ))∈C n)
    (hMr : ∀ x : ℝ, imagPart (M n ((x : ℂ),(y : ℂ)))=0)
    (hinter : (Set.range (fun x : ℝ => polarReal (perturb (accumulated H n) ((x : ℂ),(y : ℂ)))) ∩
      K '' Set.range (fun x : ℝ => polarReal (perturb (accumulated H n) ((x : ℂ),(y : ℂ))))).Nonempty) :
    ∃ x : ℝ, radialResidual (M n) ((x : ℂ),(y : ℂ))=0 := by
  have hrealD j (hj : j<n) p (hp : p∈D (j+1)) (hpr : imagPart p=0) : imagPart (H j p)=0 :=
    hrealC j hj p (hsub (j+1) (Nat.succ_le_of_lt hj) hp) hpr
  apply chart_intersection_zero (F := perturb (accumulated H n)) (S := C n)
    (prefix_injOn (S := C) n hinjC hmapC) hDC _ _
    (fun x => hsub n le_rfl (hcurveD x)) hMC hMr _ hinter
  · intro k p hp
    exact perturb_deck (prefix_deck (S := C) n (fun j hj => hperC j hj k) hmapC p hp)
  · intro p hp hpr
    exact ⟨perturb_real hpr (prefix_real (S := C) n hrealC hmapC p hp hpr),hposC p hp hpr⟩
  · intro x
    exact prefix_real_chart (S := D) hstartD n hmapD hrealD hconjD _
      (hcurveD x) (real_point x y)

theorem prefix_two_domain_radial_zero {H M : ℕ → (ℂ × ℂ) → ℂ × ℂ}
    {D : ℕ → Set (ℂ × ℂ)} {t b : ℕ → ℝ} {c ε y : ℝ}
    {κ : ℕ → ℝ≥0} {Bu Bv : ℕ → ℝ} {K : ℂ → ℂ} (n : ℕ)
    (hsub : ∀ j≤n, D j⊆polydomain (t j) (b j) (c : ℂ))
    (hmapC : ∀ j<n, Set.MapsTo (perturb (H j))
      (polydomain (t (j+1)) (b (j+1)) (c : ℂ)) (polydomain (t j) (b j) (c : ℂ)))
    (hmapD : ∀ j<n, Set.MapsTo (perturb (H j)) (D (j+1)) (D j))
    (hrealC : ∀ j<n, ∀ p∈polydomain (t (j+1)) (b (j+1)) (c : ℂ),
      imagPart p=0 → imagPart (H j p)=0)
    (hinjC : ∀ j<n, Set.InjOn (perturb (H j)) (polydomain (t (j+1)) (b (j+1)) (c : ℂ)))
    (hperC : ∀ j<n, ∀ k : ℤ, ∀ p∈polydomain (t (j+1)) (b (j+1)) (c : ℂ),
      H j (translate ((k : ℝ)*(2*Real.pi)) p)=H j p)
    (hL : ∀ j<n, LipschitzOnWith (κ j) (H j) (polydomain (t (j+1)) (b (j+1)) (c : ℂ)))
    (hb : ∀ j<n, ∀ p∈polydomain (t (j+1)) (b (j+1)) (c : ℂ),
      ‖(H j p).1‖≤Bu j ∧ ‖(H j p).2‖≤Bv j)
    (hstartD : ∀ p∈D 0, imagPart p=0 → polarReal (M 0 p)=K (polarReal p))
    (hconjD : ∀ j<n, ∀ p∈D (j+1), imagPart p=0 →
      perturb (H j) (M (j+1) p)=M j (perturb (H j) p))
    (hinter : ∀ ρ : Circle → ℝ, Continuous ρ → (∀ w, 0<ρ w) → (∀ w, ρ w<ε) →
      (RadialGeometry.graph ρ∩K '' RadialGeometry.graph ρ).Nonempty)
    (hκ : lipBudget κ n<1) (ht : 0<t n)
    (hB : (∑ i∈Finset.range n, Bv i)≤c-b n)
    (hε : y+(∑ i∈Finset.range n, Bv i)<ε)
    (hcurveD : ∀ x : ℝ, ((x : ℂ),(y : ℂ))∈D n)
    (hMC : ∀ x : ℝ, M n ((x : ℂ),(y : ℂ))∈polydomain (t n) (b n) (c : ℂ))
    (hMr : ∀ x : ℝ, imagPart (M n ((x : ℂ),(y : ℂ)))=0) :
    ∃ x : ℝ, radialResidual (M n) ((x : ℂ),(y : ℂ))=0 := by
  have hy : (y : ℂ)∈Metric.ball (c : ℂ) (b n) := (hsub n le_rfl (hcurveD 0)).2
  have hper1 j (hj : j<n) p (hp : p∈polydomain (t (j+1)) (b (j+1)) (c : ℂ)) :
      H j (translate (2*Real.pi) p)=H j p := by
    simpa only [Int.cast_one,one_mul] using hperC j hj 1 p hp
  obtain ⟨ρ,hρ,hρb,hρeq⟩ := prefix_horizontal_graph n hL hmapC hper1 hb hκ ht hy
  have hyc : |y-c|<b n := by
    simpa only [Metric.mem_ball,dist_eq_norm,← Complex.ofReal_sub,Complex.norm_real,
      Real.norm_eq_abs] using hy
  have hpos : ∀ w, 0<ρ w := by
    intro w
    have hh := (hρb w).1
    have hlo := (abs_lt.mp hyc).1
    linarith
  have hi := hinter ρ hρ hpos (fun w => ((hρb w).2).trans_lt hε)
  rw [← hρeq] at hi
  apply prefix_two_domain_chart_zero (C := fun j => polydomain (t j) (b j) (c : ℂ)) n
    hsub hmapC hmapD hrealC hinjC hperC hstartD hconjD
    (fun k p hp => translate_mem_polydomain _ hp) _ hcurveD hMC hMr hi
  intro p hp _
  exact perturb_radial_pos (fun q hq => (prefix_component_bounds
    (S := fun j => polydomain (t j) (b j) (c : ℂ)) n hb hmapC q hq).2) hB hp

end ABCFlow.NearIdentity

