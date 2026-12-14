/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.DiscAlexanderHomeomorph
import ABCFlow.InvariantLiftDiscReturn

/-! An isotopy of the actual disc monodromy, fixing its center and retaining
the original boundary rotation. Both evaluation directions are joint. -/
set_option autoImplicit false
noncomputable section
open Set
namespace ABCFlow.DiscGeometry

def normalizedReturn (f : Disc ≃ₜ Disc) (ω : ℝ) : Disc ≃ₜ Disc :=
  f.trans (rotate (Circle.exp (-ω)))

theorem normalized_return_boundary (f : Disc ≃ₜ Disc) (ω : ℝ)
    (hb : ∀ w, f (boundary w)=boundary (w*Circle.exp ω)) (w : Circle) :
    normalizedReturn f ω (boundary w)=boundary w := by
  simp only [normalizedReturn,Homeomorph.trans_apply,hb,rotate_boundary,Circle.exp_neg,mul_inv_cancel_right]

theorem normalized_return_center (f : Disc ≃ₜ Disc) (ω : ℝ) (hf : f center=center) :
    normalizedReturn f ω center=center := by
  rw [normalizedReturn,Homeomorph.trans_apply,hf,rotate_center]

def rotatingIsotopy (f : Disc ≃ₜ Disc) (ω : ℝ)
    (hb : ∀ w, f (boundary w)=boundary (w*Circle.exp ω)) (s : Icc (0 : ℝ) 1) : Disc ≃ₜ Disc :=
  (alexanderHomeomorph (normalizedReturn f ω) (normalized_return_boundary f ω hb) s).trans
    (rotate (Circle.exp ((s : ℝ)*ω)))

theorem rotating_isotopy_joint_continuous (f : Disc ≃ₜ Disc) (ω : ℝ)
    (hb : ∀ w, f (boundary w)=boundary (w*Circle.exp ω)) :
    Continuous (fun p : Icc (0 : ℝ) 1 × Disc => rotatingIsotopy f ω hb p.1 p.2) :=
  rotate_exp_joint_continuous.comp
    (((continuous_subtype_val.comp continuous_fst).mul_const ω).prodMk
      (alexander_homeomorph_joint_continuous (normalizedReturn f ω) (normalized_return_boundary f ω hb)))

theorem rotating_isotopy_inverse_joint_continuous (f : Disc ≃ₜ Disc) (ω : ℝ)
    (hb : ∀ w, f (boundary w)=boundary (w*Circle.exp ω)) :
    Continuous (fun p : Icc (0 : ℝ) 1 × Disc => (rotatingIsotopy f ω hb p.1).symm p.2) := by
  have hr : Continuous (fun p : Icc (0 : ℝ) 1 × Disc =>
      rotate ((Circle.exp ((p.1 : ℝ)*ω))⁻¹) p.2) :=
    rotate_joint_continuous.comp
      ((Circle.exp.continuous.comp ((continuous_subtype_val.comp continuous_fst).mul_const ω)).inv.prodMk continuous_snd)
  simpa only [rotatingIsotopy,Homeomorph.symm_trans_apply,rotate_symm,Function.comp_def] using
    (alexander_homeomorph_inverse_joint_continuous (normalizedReturn f ω)
      (normalized_return_boundary f ω hb)).comp (continuous_fst.prodMk hr)

theorem rotating_isotopy_zero (f : Disc ≃ₜ Disc) (ω : ℝ)
    (hb : ∀ w, f (boundary w)=boundary (w*Circle.exp ω)) :
    rotatingIsotopy f ω hb ⟨0,by simp⟩=Homeomorph.refl Disc := by
  apply Homeomorph.ext
  intro z
  change rotate (Circle.exp (0*ω))
    (alexanderHomeomorph (normalizedReturn f ω) (normalized_return_boundary f ω hb) ⟨0,by simp⟩ z)=z
  rw [zero_mul,Circle.exp_zero,rotate_one,alexander_homeomorph_zero]
  rfl

theorem rotating_isotopy_one (f : Disc ≃ₜ Disc) (ω : ℝ)
    (hb : ∀ w, f (boundary w)=boundary (w*Circle.exp ω)) :
    rotatingIsotopy f ω hb ⟨1,by simp⟩=f := by
  apply Homeomorph.ext
  intro z
  change rotate (Circle.exp (1*ω))
    (alexanderHomeomorph (normalizedReturn f ω) (normalized_return_boundary f ω hb) ⟨1,by simp⟩ z)=f z
  rw [one_mul,alexander_homeomorph_one]
  change ((rotate (Circle.exp (-ω))).trans (rotate (Circle.exp ω))) (f z)=f z
  rw [rotate_trans,Circle.exp_neg,inv_mul_cancel,rotate_one]
  rfl

theorem rotating_isotopy_center (f : Disc ≃ₜ Disc) (ω : ℝ)
    (hb : ∀ w, f (boundary w)=boundary (w*Circle.exp ω)) (hf : f center=center)
    (s : Icc (0 : ℝ) 1) : rotatingIsotopy f ω hb s center=center := by
  rw [rotatingIsotopy,Homeomorph.trans_apply,
    alexander_homeomorph_center _ _ (normalized_return_center f ω hf),rotate_center]

theorem rotating_isotopy_boundary (f : Disc ≃ₜ Disc) (ω : ℝ)
    (hb : ∀ w, f (boundary w)=boundary (w*Circle.exp ω)) (s : Icc (0 : ℝ) 1) (w : Circle) :
    rotatingIsotopy f ω hb s (boundary w)=boundary (w*Circle.exp ((s : ℝ)*ω)) := by
  rw [rotatingIsotopy,Homeomorph.trans_apply,alexander_homeomorph_boundary,rotate_boundary]

structure RotatingIsotopy (f : Disc ≃ₜ Disc) (ω : ℝ) where
  map : Icc (0 : ℝ) 1 → Disc ≃ₜ Disc
  joint : Continuous (fun p : Icc (0 : ℝ) 1 × Disc => map p.1 p.2)
  inverse_joint : Continuous (fun p : Icc (0 : ℝ) 1 × Disc => (map p.1).symm p.2)
  initial : map ⟨0,by simp⟩=Homeomorph.refl Disc
  terminal : map ⟨1,by simp⟩=f
  fixes_center : ∀ s, map s center=center
  on_boundary : ∀ s w, map s (boundary w)=boundary (w*Circle.exp ((s : ℝ)*ω))

def rotatingIsotopyData (f : Disc ≃ₜ Disc) (ω : ℝ)
    (hb : ∀ w, f (boundary w)=boundary (w*Circle.exp ω)) (hf : f center=center) :
    RotatingIsotopy f ω where
  map := rotatingIsotopy f ω hb
  joint := rotating_isotopy_joint_continuous f ω hb
  inverse_joint := rotating_isotopy_inverse_joint_continuous f ω hb
  initial := rotating_isotopy_zero f ω hb
  terminal := rotating_isotopy_one f ω hb
  fixes_center := rotating_isotopy_center f ω hb hf
  on_boundary := rotating_isotopy_boundary f ω hb

end ABCFlow.DiscGeometry

namespace ABCFlow.Moser.AnalyticInvariantLift
open Annular DiscGeometry
def discReturnIsotopy {K : ℂ → ℂ} {ρ ω : ℝ} {F : (ℂ × ℂ) → ℂ × ℂ} {V : Set (ℂ × ℂ)}
    (L : AnalyticInvariantLift (scaledPhysicalMap K ρ) ω F V) (hρ : 0<ρ)
    (e : OpenPartialHomeomorph ℂ ℂ) (he : (e : ℂ → ℂ)=K) (hzero : K 0=0)
    (hs : L.physicalClosedDisc ρ ⊆ e.source) :
    RotatingIsotopy (L.phaseDiscReturnHomeomorph hρ e he hzero hs) ω :=
  rotatingIsotopyData (L.phaseDiscReturnHomeomorph hρ e he hzero hs) ω
    (L.phase_disc_return_boundary hρ e he hzero hs) (L.phase_disc_return_zero hρ e he hzero hs)
end ABCFlow.Moser.AnalyticInvariantLift

