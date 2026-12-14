/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.MoserCorrectionLipschitz

/-! Reality of an existing inverse from a strict Lipschitz correction
and real projection, with every source/target gate explicit. -/
set_option autoImplicit false
noncomputable section
open scoped NNReal

namespace ABCFlow.RealPair

def realPart (p : ℂ × ℂ) : ℂ × ℂ := ((p.1.re : ℂ),(p.2.re : ℂ))
def imagPart (p : ℂ × ℂ) : ℂ × ℂ := p-realPart p

theorem imag_add (p q : ℂ × ℂ) : imagPart (p+q)=imagPart p+imagPart q := by
  ext <;> simp [imagPart,realPart] <;> ring

theorem imag_sub (p q : ℂ × ℂ) : imagPart (p-q)=imagPart p-imagPart q := by
  ext <;> simp [imagPart,realPart] <;> ring

theorem imag_realPart (p : ℂ × ℂ) : imagPart (realPart p)=0 := by
  ext <;> simp [imagPart,realPart]

theorem imag_norm_le (p : ℂ × ℂ) : ‖imagPart p‖≤‖p‖ := by
  have hs (z : ℂ) : ‖z-(z.re : ℂ)‖≤‖z‖ := by
    have hz : |(z-(z.re : ℂ)).im|=‖z-(z.re : ℂ)‖ :=
      Complex.abs_im_eq_norm.mpr (by simp)
    rw [← hz]
    simpa using Complex.abs_im_le_norm z
  exact max_le_max (hs p.1) (hs p.2)

theorem realPart_mem_polydomain {a b c : ℝ} {p : ℂ × ℂ}
    (hp : p∈Moser.polydomain a b (c : ℂ)) : realPart p∈Moser.polydomain a b (c : ℂ) := by
  constructor
  · have ha : 0<a := (abs_nonneg p.1.im).trans_lt hp.1
    simpa [realPart,Cohomological.strip] using ha
  · have he : (realPart p).2-(c : ℂ)=((p.2-(c : ℂ)).re : ℂ) := by
      simp [realPart]
    rw [Metric.mem_ball,dist_eq_norm,he,Complex.norm_real,Real.norm_eq_abs]
    exact (Complex.abs_re_le_norm (p.2-(c : ℂ))).trans_lt
      (by simpa only [Metric.mem_ball,dist_eq_norm] using hp.2)

theorem real_preimage {H : (ℂ × ℂ) → ℂ × ℂ} {S : Set (ℂ × ℂ)} {κ : ℝ≥0}
    (hstable : Set.MapsTo realPart S S) (hH : LipschitzOnWith κ H S) (hκ : κ<1)
    (hreal : ∀ p∈S, imagPart p=0 → imagPart (H p)=0)
    {p : ℂ × ℂ} (hp : p∈S) (hout : imagPart (p+H p)=0) : imagPart p=0 := by
  have hRp := hstable hp
  have hHR := hreal (realPart p) hRp (imag_realPart p)
  have he : imagPart p= -imagPart (H p-H (realPart p)) := by
    rw [imag_sub,hHR,sub_zero]
    rw [imag_add] at hout
    exact eq_neg_of_add_eq_zero_left hout
  have hnorm : ‖imagPart p‖≤(κ : ℝ)*‖imagPart p‖ := by
    calc
      _ = ‖imagPart (H p-H (realPart p))‖ := by rw [he,norm_neg]
      _ ≤ ‖H p-H (realPart p)‖ := imag_norm_le _
      _ ≤ (κ : ℝ)*‖p-realPart p‖ := lipschitzOnWith_iff_norm_sub_le.mp hH hp hRp
      _ = _ := rfl
  apply norm_eq_zero.mp
  have hk : (κ : ℝ)<1 := hκ
  have hn := norm_nonneg (imagPart p)
  nlinarith

theorem inverse_real {H : (ℂ × ℂ) → ℂ × ℂ}
    (e : OpenPartialHomeomorph (ℂ × ℂ) (ℂ × ℂ)) {κ : ℝ≥0}
    (he : ∀ p∈e.source, e p=p+H p)
    (hstable : Set.MapsTo realPart e.source e.source)
    (hH : LipschitzOnWith κ H e.source) (hκ : κ<1)
    (hreal : ∀ p∈e.source, imagPart p=0 → imagPart (H p)=0)
    {q : ℂ × ℂ} (hq : q∈e.target) (hqr : imagPart q=0) : imagPart (e.symm q)=0 := by
  apply real_preimage hstable hH hκ hreal (e.map_target hq)
  rw [← he (e.symm q) (e.map_target hq),e.right_inv hq]
  exact hqr

end ABCFlow.RealPair

