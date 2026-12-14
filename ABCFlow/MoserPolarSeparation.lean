/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.MoserHorizontalGraph
import ABCFlow.MoserMapDeck

/-! Positive real polar fibers differ by an integer angular turn. The actual
source injectivity of the correction then recovers the original radial
coordinate; norm equality alone would not recover that coordinate. -/
set_option autoImplicit false
noncomputable section

namespace ABCFlow.Moser
open Cohomological

theorem correction_int_deck (f g : (ℂ × ℂ) → ℂ) (ω γ : ℝ) (n : ℤ) (p : ℂ × ℂ) :
    correction f g ω γ (translate ((n : ℝ)*(2*Real.pi)) p)=correction f g ω γ p := by
  have hh := correction_periodic (fun z => f (z,p.2)) (fun z => g (z,p.2)) ω γ
  apply Prod.ext
  · simpa only [correction,familyU,familyV,translate,Complex.ofReal_mul,Complex.ofReal_intCast]
      using (hh.1.int_mul n p.1)
  · simpa only [correction,familyU,familyV,translate,Complex.ofReal_mul,Complex.ofReal_intCast]
      using (hh.2.int_mul n p.1)

theorem changeMap_int_deck (f g : (ℂ × ℂ) → ℂ) (ω γ : ℝ) (n : ℤ) (p : ℂ × ℂ) :
    changeMap f g ω γ (translate ((n : ℝ)*(2*Real.pi)) p)=
      translate ((n : ℝ)*(2*Real.pi)) (changeMap f g ω γ p) := by
  simp only [changeMap,correction_int_deck]
  ext <;> simp [translate] <;> ring

theorem polarReal_norm (p : ℂ × ℂ) : ‖polarReal p‖=|p.2.re| := by
  simp [polarReal,norm_smul,Real.norm_eq_abs,Circle.norm_coe]

theorem polarReal_eq_deck {p q : ℂ × ℂ}
    (hp : RealPair.imagPart p=0) (hq : RealPair.imagPart q=0)
    (hpPos : 0<p.2.re) (hqPos : 0<q.2.re) (he : polarReal p=polarReal q) :
    ∃ n : ℤ, p=translate ((n : ℝ)*(2*Real.pi)) q := by
  have hr : p.2.re=q.2.re := by
    have hh := congrArg norm he
    simpa only [polarReal_norm,abs_of_pos hpPos,abs_of_pos hqPos] using hh
  have hexp : Circle.exp p.1.re=Circle.exp q.1.re := by
    have hc : (p.2.re : ℂ)≠0 := Complex.ofReal_ne_zero.mpr (ne_of_gt hpPos)
    have hm : (p.2.re : ℂ)*(Circle.exp p.1.re : ℂ)=
        (p.2.re : ℂ)*(Circle.exp q.1.re : ℂ) := by
      simpa only [polarReal,← hr,Complex.real_smul] using he
    exact Subtype.ext (mul_left_cancel₀ hc hm)
  obtain ⟨n,hn⟩ := Circle.exp_eq_exp.mp hexp
  refine ⟨n,?_⟩
  have hpi := (RealPair.imag_eq_zero_iff p).mp hp
  have hqi := (RealPair.imag_eq_zero_iff q).mp hq
  apply Prod.ext <;> apply Complex.ext <;> simp [translate,hn,hr,hpi.1,hpi.2,hqi.1,hqi.2]

theorem corrected_polar_radial_separation {f g : (ℂ × ℂ) → ℂ} {ω γ a b : ℝ} {c : ℂ}
    (e : OpenPartialHomeomorph (ℂ × ℂ) (ℂ × ℂ))
    (he : (e : (ℂ × ℂ) → ℂ × ℂ)=changeMap f g ω γ)
    (hsource : e.source=polydomain a b c) {p q : ℂ × ℂ}
    (hp : p∈e.source) (hq : q∈e.source)
    (hep : RealPair.imagPart (e p)=0) (heq : RealPair.imagPart (e q)=0)
    (hpPos : 0<(e p).2.re) (hqPos : 0<(e q).2.re)
    (hpolar : polarReal (e p)=polarReal (e q)) : p.2=q.2 := by
  obtain ⟨n,hn⟩ := polarReal_eq_deck hep heq hpPos hqPos hpolar
  have hd : translate ((n : ℝ)*(2*Real.pi)) q∈e.source := by
    rw [hsource] at hq ⊢
    exact translate_mem_polydomain _ hq
  have hcomm : e (translate ((n : ℝ)*(2*Real.pi)) q)=
      translate ((n : ℝ)*(2*Real.pi)) (e q) := by
    simpa only [he] using changeMap_int_deck f g ω γ n q
  have hpq := e.injOn hp hd (hn.trans hcomm.symm)
  simpa only [translate] using congrArg Prod.snd hpq

end ABCFlow.Moser

