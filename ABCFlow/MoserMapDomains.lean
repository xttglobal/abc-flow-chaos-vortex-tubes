/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.MoserCorrectionLipschitz

/-! Explicit forward domains for a displacement and the perturbed twist map.
The twist and real parameter center are retained in the angle-width estimate. -/
set_option autoImplicit false
noncomputable section

namespace ABCFlow.Moser
open Cohomological

def changeMap (f g : (ℂ × ℂ) → ℂ) (ω γ : ℝ) (p : ℂ × ℂ) : ℂ × ℂ :=
  p+correction f g ω γ p

def twistMap (f g : (ℂ × ℂ) → ℂ) (ν γ : ℝ) (p : ℂ × ℂ) : ℂ × ℂ :=
  (p.1+(ν : ℂ)+(γ : ℂ)*p.2+f p,p.2+g p)

def translate (ω : ℝ) (p : ℂ × ℂ) : ℂ × ℂ := (p.1+(ω : ℂ),p.2)

theorem polydomain_mono {a b A B : ℝ} {c : ℂ} (ha : a≤A) (hb : b≤B) :
    polydomain a b c⊆polydomain A B c :=
  fun _ hp => ⟨lt_of_lt_of_le hp.1 ha,lt_of_lt_of_le hp.2 hb⟩

theorem displacement_mapsTo {H : (ℂ × ℂ) → ℂ × ℂ} {α β Bu Bv : ℝ} {c : ℂ}
    (hu : ∀ p∈polydomain α β c, ‖(H p).1‖≤Bu)
    (hv : ∀ p∈polydomain α β c, ‖(H p).2‖≤Bv) :
    Set.MapsTo (fun p => p+H p) (polydomain α β c) (polydomain (α+Bu) (β+Bv) c) := by
  intro p hp
  constructor
  · change |p.1.im+(H p).1.im|<α+Bu
    exact (abs_add_le _ _).trans_lt
      (add_lt_add_of_lt_of_le hp.1 ((Complex.abs_im_le_norm _).trans (hu p hp)))
  · change dist (p.2+(H p).2) c<β+Bv
    rw [dist_eq_norm]
    calc
      ‖p.2+(H p).2-c‖ = ‖(p.2-c)+(H p).2‖ := by congr 1; abel
      _ ≤ ‖p.2-c‖+‖(H p).2‖ := norm_add_le _ _
      _ < β+Bv := add_lt_add_of_lt_of_le
        (by simpa only [Metric.mem_ball,dist_eq_norm] using hp.2) (hv p hp)

theorem twistMap_mapsTo {f g : (ℂ × ℂ) → ℂ} {ν γ y₀ A B a d Kf Kg : ℝ}
    (hf : ∀ p∈polydomain A B (y₀ : ℂ), ‖f p‖≤Kf)
    (hg : ∀ p∈polydomain A B (y₀ : ℂ), ‖g p‖≤Kg)
    (hangle : A+|γ| * B+Kf≤a) (hradial : B+Kg≤d) :
    Set.MapsTo (twistMap f g ν γ) (polydomain A B (y₀ : ℂ)) (polydomain a d (y₀ : ℂ)) := by
  intro p hp
  have him : |p.2.im|≤B := by
    simpa only [zero_add] using im_bound_of_mem_closedBall
      (show |((y₀ : ℂ)).im|≤0 by simp)
      (Metric.ball_subset_closedBall hp.2)
  constructor
  · change |(p.1+(ν : ℂ)+(γ : ℂ)*p.2+f p).im|<a
    simp only [Complex.add_im,Complex.ofReal_im,Complex.mul_im,Complex.ofReal_re,
      zero_mul,add_zero]
    calc
      |p.1.im+γ*p.2.im+(f p).im| ≤ |p.1.im|+|γ*p.2.im|+|(f p).im| :=
        (abs_add_le _ _).trans (add_le_add (abs_add_le _ _) (le_refl _))
      _ = |p.1.im|+|γ| * |p.2.im|+|(f p).im| := by rw [abs_mul]
      _ ≤ |p.1.im|+|γ| * B+Kf := add_le_add
        (add_le_add (le_refl _) (mul_le_mul_of_nonneg_left him (abs_nonneg γ)))
        ((Complex.abs_im_le_norm _).trans (hf p hp))
      _ < A+|γ| * B+Kf := by
        have hpx : |p.1.im|<A := hp.1
        linarith
      _ ≤ a := hangle
  · change dist (p.2+g p) (y₀ : ℂ)<d
    rw [dist_eq_norm]
    calc
      ‖p.2+g p-(y₀ : ℂ)‖ = ‖(p.2-(y₀ : ℂ))+g p‖ := by congr 1; abel
      _ ≤ ‖p.2-(y₀ : ℂ)‖+‖g p‖ := norm_add_le _ _
      _ < B+Kg := add_lt_add_of_lt_of_le (by simpa only [Metric.mem_ball,dist_eq_norm] using hp.2) (hg p hp)
      _ ≤ d := hradial

theorem twistMap_contDiffOn {f g : (ℂ × ℂ) → ℂ} {S : Set (ℂ × ℂ)}
    (hf : ContDiffOn ℂ 1 f S) (hg : ContDiffOn ℂ 1 g S) (ν γ : ℝ) :
    ContDiffOn ℂ 1 (twistMap f g ν γ) S :=
  (((contDiffOn_fst.add contDiffOn_const).add (contDiffOn_const.mul contDiffOn_snd)).add hf).prodMk
    (contDiffOn_snd.add hg)

end ABCFlow.Moser

