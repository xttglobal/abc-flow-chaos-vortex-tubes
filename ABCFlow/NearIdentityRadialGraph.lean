/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.NearIdentityComposition
import ABCFlow.MoserIntersectionZero

/-! Radial graph and fiber geometry for an arbitrary accumulated displacement.
The original planar map is retained. Reality is explicit where it is needed
for fiber separation; polarReal range bookkeeping alone needs no reality. -/
set_option autoImplicit false
noncomputable section
open scoped NNReal

namespace ABCFlow.NearIdentity
open Moser RealPair

theorem horizontal_graph {H : (ℂ × ℂ) → ℂ × ℂ} {t b c y Bu Bv : ℝ} {κ : ℝ≥0}
    (hH : LipschitzOnWith κ H (polydomain t b (c : ℂ))) (hκ : κ<1)
    (hper : ∀ p∈polydomain t b (c : ℂ), H (translate (2*Real.pi) p)=H p)
    (hb : ∀ p∈polydomain t b (c : ℂ), ‖(H p).1‖≤Bu ∧ ‖(H p).2‖≤Bv)
    (ht : 0<t) (hy : (y : ℂ)∈Metric.ball (c : ℂ) b) :
    ∃ ρ : Circle → ℝ, Continuous ρ ∧ (∀ w, y-Bv≤ρ w ∧ ρ w≤y+Bv) ∧
      Set.range (fun x : ℝ => polarReal (perturb H ((x : ℂ),(y : ℂ))))=RadialGeometry.graph ρ := by
  let u := fun x : ℝ => (H ((x : ℂ),(y : ℂ))).1.re
  let v := fun x : ℝ => (H ((x : ℂ),(y : ℂ))).2.re
  have hL := component_real_lipschitz hH ht hy
  have hp : Function.Periodic u (2*Real.pi) ∧ Function.Periodic v (2*Real.pi) := by
    constructor
    · intro x
      simpa only [u,translate,Complex.ofReal_add] using
        congrArg (fun p : ℂ × ℂ => p.1.re) (hper _ (horizontal_mem ht hy x))
    · intro x
      simpa only [v,translate,Complex.ofReal_add] using
        congrArg (fun p : ℂ × ℂ => p.2.re) (hper _ (horizontal_mem ht hy x))
  have hu : ∀ x, |u x|≤Bu := fun x =>
    (Complex.abs_re_le_norm _).trans (hb _ (horizontal_mem ht hy x)).1
  have hv : ∀ x, |v x|≤Bv := fun x =>
    (Complex.abs_re_le_norm _).trans (hb _ (horizontal_mem ht hy x)).2
  obtain ⟨ρ,hρ,hρb,hρeq⟩ := graph_of_real_slices hL.1 hκ hL.2.continuous hp.1 hp.2 hu hv y
  refine ⟨ρ,hρ,hρb,?_⟩
  have heq : (fun x : ℝ => polarReal (perturb H ((x : ℂ),(y : ℂ))))=
      (fun x : ℝ => (y+v x) • (Circle.exp (x+u x) : ℂ)) := by
    funext x
    simp [polarReal,perturb,u,v]
  rw [heq]
  exact hρeq

theorem perturb_radial_pos {H : (ℂ × ℂ) → ℂ × ℂ} {t b c Bv : ℝ}
    (hb : ∀ p∈polydomain t b (c : ℂ), ‖(H p).2‖≤Bv) (hB : Bv≤c-b)
    {p : ℂ × ℂ} (hp : p∈polydomain t b (c : ℂ)) : 0<(perturb H p).2.re := by
  have hv := (Complex.abs_re_le_norm (H p).2).trans (hb p hp)
  have hd : ‖p.2-(c : ℂ)‖<b := by
    simpa only [Metric.mem_ball,dist_eq_norm] using hp.2
  have hr : |p.2.re-c|<b := by
    simpa only [Complex.sub_re,Complex.ofReal_re] using
      (Complex.abs_re_le_norm (p.2-(c : ℂ))).trans_lt hd
  have hlo := (abs_lt.mp hr).1
  have hvlo := (abs_le.mp hv).1
  change 0<p.2.re+(H p).2.re
  linarith

theorem polar_radial_separation {F : (ℂ × ℂ) → ℂ × ℂ} {S : Set (ℂ × ℂ)}
    (hF : Set.InjOn F S)
    (hD : ∀ n : ℤ, Set.MapsTo (translate ((n : ℝ)*(2*Real.pi))) S S)
    (hFD : ∀ n : ℤ, ∀ p∈S,
      F (translate ((n : ℝ)*(2*Real.pi)) p)=translate ((n : ℝ)*(2*Real.pi)) (F p))
    {p q : ℂ × ℂ} (hp : p∈S) (hq : q∈S)
    (hep : imagPart (F p)=0) (heq : imagPart (F q)=0)
    (hpPos : 0<(F p).2.re) (hqPos : 0<(F q).2.re)
    (he : polarReal (F p)=polarReal (F q)) : p.2=q.2 := by
  obtain ⟨n,hn⟩ := polarReal_eq_deck hep heq hpPos hqPos he
  have hh := hF hp (hD n hq) (hn.trans (hFD n q hq).symm)
  simpa only [translate] using congrArg Prod.snd hh

theorem chart_intersection_zero {F N : (ℂ × ℂ) → ℂ × ℂ} {S : Set (ℂ × ℂ)}
    {K : ℂ → ℂ} {y : ℝ}
    (hF : Set.InjOn F S)
    (hD : ∀ n : ℤ, Set.MapsTo (translate ((n : ℝ)*(2*Real.pi))) S S)
    (hFD : ∀ n : ℤ, ∀ p∈S,
      F (translate ((n : ℝ)*(2*Real.pi)) p)=translate ((n : ℝ)*(2*Real.pi)) (F p))
    (hgood : ∀ p∈S, imagPart p=0 → imagPart (F p)=0 ∧ 0<(F p).2.re)
    (hcurve : ∀ x : ℝ, ((x : ℂ),(y : ℂ))∈S)
    (hN : ∀ x : ℝ, N ((x : ℂ),(y : ℂ))∈S)
    (hNreal : ∀ x : ℝ, imagPart (N ((x : ℂ),(y : ℂ)))=0)
    (hchart : ∀ x : ℝ, polarReal (F (N ((x : ℂ),(y : ℂ))))=
      K (polarReal (F ((x : ℂ),(y : ℂ)))))
    (hinter : (Set.range (fun x : ℝ => polarReal (F ((x : ℂ),(y : ℂ)))) ∩
      K '' Set.range (fun x : ℝ => polarReal (F ((x : ℂ),(y : ℂ))))).Nonempty) :
    ∃ x : ℝ, radialResidual N ((x : ℂ),(y : ℂ))=0 := by
  apply intersection_radial_zero (S := {p∈S | imagPart p=0})
    (χ := fun p => polarReal (F p)) (K := K)
    (fun x => ⟨hcurve x,real_point x y⟩) (fun x => ⟨hN x,hNreal x⟩) hchart _ hinter
  intro p hp q hq he
  have hgp := hgood p hp.1 hp.2
  have hgq := hgood q hq.1 hq.2
  exact polar_radial_separation hF hD hFD hp.1 hq.1 hgp.1 hgq.1 hgp.2 hgq.2 he

end ABCFlow.NearIdentity

