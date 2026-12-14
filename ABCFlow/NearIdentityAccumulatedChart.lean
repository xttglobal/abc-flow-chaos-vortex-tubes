/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.NearIdentitySymmetries
import ABCFlow.NearIdentityRadialGraph

/-! Finite actual accumulated charts retain the same original planar map.
All inner-step conjugacies, source gates and total graph budgets are explicit.
No planar intersection property is assigned to the new conjugated maps. -/
set_option autoImplicit false
noncomputable section
open scoped NNReal BigOperators

namespace ABCFlow.NearIdentity
open Moser RealPair

theorem accumulated_injOn {H : ℕ → (ℂ × ℂ) → ℂ × ℂ} {S : ℕ → Set (ℂ × ℂ)}
    (hH : ∀ n, Set.InjOn (perturb (H n)) (S (n+1)))
    (hmap : ∀ n, Set.MapsTo (perturb (H n)) (S (n+1)) (S n)) (n : ℕ) :
    Set.InjOn (perturb (accumulated H n)) (S n) := by
  induction n with
  | zero => intro p hp q hq he; simpa [accumulated,perturb] using he
  | succ n ih => exact compose_injOn (hH n) ih (hmap n)

theorem accumulated_contDiffOn {H : ℕ → (ℂ × ℂ) → ℂ × ℂ} {S : ℕ → Set (ℂ × ℂ)}
    (hH : ∀ n, ContDiffOn ℂ 1 (H n) (S (n+1)))
    (hmap : ∀ n, Set.MapsTo (perturb (H n)) (S (n+1)) (S n)) (n : ℕ) :
    ContDiffOn ℂ 1 (accumulated H n) (S n) := by
  induction n with
  | zero => exact contDiffOn_const
  | succ n ih => exact compose_contDiffOn (hH n) ih (hmap n)

theorem accumulated_chart {H M : ℕ → (ℂ × ℂ) → ℂ × ℂ}
    {S : ℕ → Set (ℂ × ℂ)} {K : ℂ → ℂ}
    (hmap : ∀ n, Set.MapsTo (perturb (H n)) (S (n+1)) (S n))
    (hstart : ∀ p∈S 0, polarReal (M 0 p)=K (polarReal p))
    (hconj : ∀ n, ∀ p∈S (n+1),
      perturb (H n) (M (n+1) p)=M n (perturb (H n) p))
    (n : ℕ) {p : ℂ × ℂ} (hp : p∈S n) :
    polarReal (perturb (accumulated H n) (M n p))=
      K (polarReal (perturb (accumulated H n) p)) := by
  induction n generalizing p with
  | zero => simpa only [accumulated,perturb,add_zero] using hstart p hp
  | succ n ih =>
    rw [accumulated,perturb_compose,perturb_compose,hconj n p hp]
    exact ih (hmap n hp)

theorem accumulated_horizontal_graph {H : ℕ → (ℂ × ℂ) → ℂ × ℂ}
    {t b : ℕ → ℝ} {c : ℝ} {κ : ℕ → ℝ≥0} {Bu Bv : ℕ → ℝ}
    (hL : ∀ j, LipschitzOnWith (κ j) (H j) (polydomain (t (j+1)) (b (j+1)) (c : ℂ)))
    (hmap : ∀ j, Set.MapsTo (perturb (H j))
      (polydomain (t (j+1)) (b (j+1)) (c : ℂ)) (polydomain (t j) (b j) (c : ℂ)))
    (hper : ∀ j, ∀ p∈polydomain (t (j+1)) (b (j+1)) (c : ℂ),
      H j (translate (2*Real.pi) p)=H j p)
    (hb : ∀ j, ∀ p∈polydomain (t (j+1)) (b (j+1)) (c : ℂ),
      ‖(H j p).1‖≤Bu j ∧ ‖(H j p).2‖≤Bv j)
    (n : ℕ) (hκ : lipBudget κ n<1) (ht : 0<t n)
    {y : ℝ} (hy : (y : ℂ)∈Metric.ball (c : ℂ) (b n)) :
    ∃ ρ : Circle → ℝ, Continuous ρ ∧
      (∀ w, y-(∑ i∈Finset.range n, Bv i)≤ρ w ∧ ρ w≤y+(∑ i∈Finset.range n, Bv i)) ∧
      Set.range (fun x : ℝ => polarReal (perturb (accumulated H n) ((x : ℂ),(y : ℂ))))=
        RadialGeometry.graph ρ :=
  horizontal_graph (accumulated_lipschitz (S := fun j => polydomain (t j) (b j) (c : ℂ)) hL hmap n) hκ
    (fun p hp => accumulated_deck (S := fun j => polydomain (t j) (b j) (c : ℂ)) hper hmap n hp)
    (fun p hp => accumulated_component_bounds (S := fun j => polydomain (t j) (b j) (c : ℂ)) hb hmap n hp) ht hy

theorem accumulated_radial_zero {H M : ℕ → (ℂ × ℂ) → ℂ × ℂ}
    {t b : ℕ → ℝ} {c ε : ℝ} {κ : ℕ → ℝ≥0} {Bu Bv : ℕ → ℝ} {K : ℂ → ℂ}
    (hL : ∀ j, LipschitzOnWith (κ j) (H j) (polydomain (t (j+1)) (b (j+1)) (c : ℂ)))
    (hmap : ∀ j, Set.MapsTo (perturb (H j))
      (polydomain (t (j+1)) (b (j+1)) (c : ℂ)) (polydomain (t j) (b j) (c : ℂ)))
    (hper : ∀ j, ∀ k : ℤ, ∀ p∈polydomain (t (j+1)) (b (j+1)) (c : ℂ),
      H j (translate ((k : ℝ)*(2*Real.pi)) p)=H j p)
    (hb : ∀ j, ∀ p∈polydomain (t (j+1)) (b (j+1)) (c : ℂ),
      ‖(H j p).1‖≤Bu j ∧ ‖(H j p).2‖≤Bv j)
    (hreal : ∀ j, ∀ p∈polydomain (t (j+1)) (b (j+1)) (c : ℂ),
      imagPart p=0 → imagPart (H j p)=0)
    (hinj : ∀ j, Set.InjOn (perturb (H j)) (polydomain (t (j+1)) (b (j+1)) (c : ℂ)))
    (hstart : ∀ p∈polydomain (t 0) (b 0) (c : ℂ), polarReal (M 0 p)=K (polarReal p))
    (hconj : ∀ j, ∀ p∈polydomain (t (j+1)) (b (j+1)) (c : ℂ),
      perturb (H j) (M (j+1) p)=M j (perturb (H j) p))
    (hinter : ∀ ρ : Circle → ℝ, Continuous ρ → (∀ w, 0<ρ w) → (∀ w, ρ w<ε) →
      (RadialGeometry.graph ρ∩K '' RadialGeometry.graph ρ).Nonempty)
    (n : ℕ) (hκ : lipBudget κ n<1) (ht : 0<t n)
    {y : ℝ} (hy : (y : ℂ)∈Metric.ball (c : ℂ) (b n))
    (hB : (∑ i∈Finset.range n, Bv i)≤c-b n)
    (hε : y+(∑ i∈Finset.range n, Bv i)<ε)
    (hM : ∀ x : ℝ, M n ((x : ℂ),(y : ℂ))∈polydomain (t n) (b n) (c : ℂ))
    (hMr : ∀ x : ℝ, imagPart (M n ((x : ℂ),(y : ℂ)))=0) :
    ∃ x : ℝ, radialResidual (M n) ((x : ℂ),(y : ℂ))=0 := by
  have hper1 j p (hp : p∈polydomain (t (j+1)) (b (j+1)) (c : ℂ)) :
      H j (translate (2*Real.pi) p)=H j p := by
    simpa only [Int.cast_one,one_mul] using hper j 1 p hp
  obtain ⟨ρ,hρ,hρb,hρeq⟩ := accumulated_horizontal_graph hL hmap hper1 hb n hκ ht hy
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
  apply chart_intersection_zero (F := perturb (accumulated H n))
    (S := polydomain (t n) (b n) (c : ℂ))
    (accumulated_injOn (S := fun j => polydomain (t j) (b j) (c : ℂ)) hinj hmap n)
    (fun k p hp => translate_mem_polydomain _ hp) _ _
    (fun x => horizontal_mem ht hy x) hM hMr _ hi
  · intro k p hp
    exact perturb_deck (accumulated_deck (S := fun j => polydomain (t j) (b j) (c : ℂ))
      (fun j => hper j k) hmap n hp)
  · intro p hp hpr
    exact ⟨perturb_real hpr (accumulated_real (S := fun j => polydomain (t j) (b j) (c : ℂ))
      hreal hmap n hp hpr),
      perturb_radial_pos (fun q hq => (accumulated_component_bounds
        (S := fun j => polydomain (t j) (b j) (c : ℂ)) hb hmap n hq).2) hB hp⟩
  · intro x
    exact accumulated_chart (S := fun j => polydomain (t j) (b j) (c : ℂ))
      hmap hstart hconj n (horizontal_mem ht hy x)

end ABCFlow.NearIdentity

