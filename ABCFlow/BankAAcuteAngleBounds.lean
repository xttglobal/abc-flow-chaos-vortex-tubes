/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.TrigInterval
import Mathlib.Geometry.Euclidean.Angle.Unoriented.Basic
import Mathlib.Analysis.InnerProductSpace.PiL2

/-! Euclidean normal-line angles, with a square-root-free rational certificate
for the actual reduced normal vectors. Degrees are literal real degrees. -/
set_option autoImplicit false
noncomputable section
open Set
namespace ABCFlow.BankAAcuteAngleBounds

def acuteAngle {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
    (u v : V) : ℝ := Real.arccos (|inner ℝ u v|/(‖u‖*‖v‖))

theorem acuteAngle_eq_min {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
    (u v : V) : acuteAngle u v = min (InnerProductGeometry.angle u v)
      (Real.pi-InnerProductGeometry.angle u v) := by
  have he : |inner ℝ u v|/(‖u‖*‖v‖) = |inner ℝ u v/(‖u‖*‖v‖)| := by
    rw [abs_div,abs_of_nonneg (mul_nonneg (norm_nonneg _) (norm_nonneg _))]
  rw [acuteAngle,he,InnerProductGeometry.angle]
  by_cases h : 0 ≤ inner ℝ u v/(‖u‖*‖v‖)
  · rw [abs_of_nonneg h,min_eq_left]
    have hh := Real.arccos_le_pi_div_two.mpr h
    linarith
  · have hn := le_of_not_ge h
    rw [abs_of_nonpos hn,Real.arccos_neg,min_eq_right]
    have hh := Real.arccos_le_arccos hn
    rw [Real.arccos_zero] at hh
    linarith

theorem acuteAngle_smul {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
    (u v : V) {r s : ℝ} (hr : r ≠ 0) (hs : s ≠ 0) :
    acuteAngle (r • u) (s • v) = acuteAngle u v := by
  unfold acuteAngle
  rw [real_inner_smul_left,real_inner_smul_right,norm_smul,norm_smul,
    Real.norm_eq_abs,Real.norm_eq_abs,abs_mul,abs_mul]
  congr 1
  have he : |r| * (|s| * |inner ℝ u v|) = (|r| * |s|) * |inner ℝ u v| := by ring
  have hd : (|r| * ‖u‖)*(|s| * ‖v‖) = (|r| * |s|)*(‖u‖*‖v‖) := by ring
  rw [he,hd,mul_div_mul_left _ _ (mul_ne_zero (abs_ne_zero.mpr hr) (abs_ne_zero.mpr hs))]

theorem acuteAngle_isometry {V W : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
    [NormedAddCommGroup W] [InnerProductSpace ℝ W] (f : V →ₗᵢ[ℝ] W) (u v : V) :
    acuteAngle (f u) (f v) = acuteAngle u v := by
  simp only [acuteAngle,f.inner_map_map,f.norm_map]

def normal (p : ℝ) : EuclideanSpace ℝ (Fin 3) := WithLp.toLp 2 ![1,p,1]
def cosine (p q : ℝ) : ℝ := |inner ℝ (normal p) (normal (-q))|/(‖normal p‖*‖normal (-q)‖)
def cosineSquare (p q : ℝ) : ℝ := (2-p*q)^2/((2+p^2)*(2+q^2))
def slopeAngle (p q : ℝ) : ℝ := acuteAngle (normal p) (normal (-q))
def slopeDegrees (p q : ℝ) : ℝ := 180*slopeAngle p q/Real.pi

theorem inner_normals (p q : ℝ) : inner ℝ (normal p) (normal (-q)) = 2-p*q := by
  simp [normal,PiLp.inner_apply,Fin.sum_univ_succ]
  ring

theorem norm_squared (p : ℝ) : ‖normal p‖^2 = 2+p^2 := by
  simp [EuclideanSpace.real_norm_sq_eq,normal,Fin.sum_univ_succ]
  ring

theorem cosine_nonneg (p q : ℝ) : 0 ≤ cosine p q := by
  exact div_nonneg (abs_nonneg _) (mul_nonneg (norm_nonneg _) (norm_nonneg _))

theorem cosine_squared (p q : ℝ) : (cosine p q)^2 = cosineSquare p q := by
  simp only [cosine,inner_normals,div_pow,sq_abs,mul_pow,norm_squared,neg_sq,cosineSquare]

theorem cosine_squared_mul (p q : ℝ) :
    (cosine p q)^2*((2+p^2)*(2+q^2)) = (2-p*q)^2 := by
  rw [cosine_squared,cosineSquare,div_mul_cancel₀ _ (by positivity)]

theorem degrees_mem_of_cosine_bounds (p q a b : ℝ)
    (ha : 0 ≤ a) (hab : a ≤ b) (hb : b ≤ 90)
    (hl : Real.cos (b*Real.pi/180) ≤ cosine p q)
    (hu : cosine p q ≤ Real.cos (a*Real.pi/180)) :
    slopeDegrees p q ∈ Icc a b := by
  have hA0 : 0 ≤ a*Real.pi/180 := by positivity
  have hB0 : 0 ≤ b*Real.pi/180 := by have := ha.trans hab; positivity
  have hπa := mul_le_mul_of_nonneg_right (hab.trans hb) Real.pi_pos.le
  have hπb := mul_le_mul_of_nonneg_right hb Real.pi_pos.le
  have hApi : a*Real.pi/180 ≤ Real.pi := by nlinarith [Real.pi_pos]
  have hBpi : b*Real.pi/180 ≤ Real.pi := by nlinarith [Real.pi_pos]
  have hL := Real.arccos_le_arccos hu
  have hU := Real.arccos_le_arccos hl
  rw [Real.arccos_cos hA0 hApi] at hL
  rw [Real.arccos_cos hB0 hBpi] at hU
  change a ≤ 180*Real.arccos (cosine p q)/Real.pi ∧
    180*Real.arccos (cosine p q)/Real.pi ≤ b
  constructor
  · apply (le_div_iff₀ Real.pi_pos).mpr
    linarith
  · apply (div_le_iff₀ Real.pi_pos).mpr
    linarith

theorem degrees_mem_of_square_bounds (p q a b : ℝ)
    (ha : 0 ≤ a) (hab : a ≤ b) (hb : b ≤ 90)
    (hl : (Real.cos (b*Real.pi/180))^2 ≤ cosineSquare p q)
    (hu : cosineSquare p q ≤ (Real.cos (a*Real.pi/180))^2) :
    slopeDegrees p q ∈ Icc a b := by
  apply degrees_mem_of_cosine_bounds p q a b ha hab hb
  · exact le_of_sq_le_sq (by rwa [cosine_squared]) (cosine_nonneg p q)
  · apply le_of_sq_le_sq (by rwa [cosine_squared])
    apply Real.cos_nonneg_of_mem_Icc
    have hπa := mul_le_mul_of_nonneg_right (hab.trans hb) Real.pi_pos.le
    have hapos := mul_nonneg ha Real.pi_pos.le
    constructor <;> nlinarith [Real.pi_pos]

def numeratorBox (P Q : RationalInterval) : RationalInterval :=
  ((RationalInterval.point 2).add (P.mul Q).neg).pow 2
def denominatorBox (P Q : RationalInterval) : RationalInterval :=
  ((RationalInterval.point 2).add (P.pow 2)).mul
    ((RationalInterval.point 2).add (Q.pow 2))

theorem numerator_mem {p q : ℝ} {P Q : RationalInterval} (hp : p ∈ P) (hq : q ∈ Q) :
    (2-p*q)^2 ∈ numeratorBox P Q := by
  simpa only [numeratorBox,sub_eq_add_neg,Rat.cast_ofNat] using
    RationalInterval.pow_mem (RationalInterval.add_mem (RationalInterval.mem_point 2)
      (RationalInterval.neg_mem (RationalInterval.mul_mem hp hq))) 2

theorem denominator_mem {p q : ℝ} {P Q : RationalInterval} (hp : p ∈ P) (hq : q ∈ Q) :
    (2+p^2)*(2+q^2) ∈ denominatorBox P Q := by
  simpa only [denominatorBox,Rat.cast_ofNat] using RationalInterval.mul_mem
    (RationalInterval.add_mem (RationalInterval.mem_point 2) (RationalInterval.pow_mem hp 2))
    (RationalInterval.add_mem (RationalInterval.mem_point 2) (RationalInterval.pow_mem hq 2))

/-- Four finite rational comparisons suffice. Ca encloses cosine at the lower
degree endpoint; Cb encloses cosine at the upper degree endpoint. -/
def Gates (P Q Ca Cb : RationalInterval) : Prop :=
  0 ≤ Ca.lo ∧ 0 ≤ Cb.hi ∧
  Cb.hi^2*(denominatorBox P Q).hi ≤ (numeratorBox P Q).lo ∧
  (numeratorBox P Q).hi ≤ Ca.lo^2*(denominatorBox P Q).lo

instance (P Q Ca Cb : RationalInterval) : Decidable (Gates P Q Ca Cb) :=
  inferInstanceAs (Decidable (_ ∧ _ ∧ _ ∧ _))

theorem degrees_mem_of_intervals {p q : ℝ} {P Q Ca Cb : RationalInterval} {a b : ℚ}
    (hp : p ∈ P) (hq : q ∈ Q) (ha : 0 ≤ a) (hab : a ≤ b) (hb : b ≤ 90)
    (hca : Real.cos ((a:ℝ)*Real.pi/180) ∈ Ca)
    (hcb : Real.cos ((b:ℝ)*Real.pi/180) ∈ Cb) (hg : Gates P Q Ca Cb) :
    slopeDegrees p q ∈ (⟨a,b⟩ : RationalInterval) := by
  have hN := numerator_mem hp hq
  have hD := denominator_mem hp hq
  have hzero := cosine_nonneg p q
  have he := cosine_squared_mul p q
  have hd : 0 < (2+p^2)*(2+q^2) := by positivity
  have hca0 : (0:ℝ) ≤ Ca.lo := by exact_mod_cast hg.1
  have hcb0 : (0:ℝ) ≤ Cb.hi := by exact_mod_cast hg.2.1
  have hl : (Cb.hi:ℝ)^2*(denominatorBox P Q).hi ≤ (numeratorBox P Q).lo := by
    exact_mod_cast hg.2.2.1
  have hu : (numeratorBox P Q).hi ≤ (Ca.lo:ℝ)^2*(denominatorBox P Q).lo := by
    exact_mod_cast hg.2.2.2
  have hlow : (Cb.hi:ℝ)^2 ≤ (cosine p q)^2 := by
    have hm := mul_le_mul_of_nonneg_left hD.2 (sq_nonneg (Cb.hi:ℝ))
    apply (mul_le_mul_iff_left₀ hd).mp
    nlinarith only [hm,hl,hN.1,he]
  have hhigh : (cosine p q)^2 ≤ (Ca.lo:ℝ)^2 := by
    have hm := mul_le_mul_of_nonneg_left hD.1 (sq_nonneg (Ca.lo:ℝ))
    apply (mul_le_mul_iff_left₀ hd).mp
    nlinarith only [hm,hu,hN.2,he]
  exact degrees_mem_of_cosine_bounds p q a b (by exact_mod_cast ha)
    (by exact_mod_cast hab) (by exact_mod_cast hb)
    (hcb.2.trans (le_of_sq_le_sq hlow hzero))
    ((le_of_sq_le_sq hhigh hca0).trans hca.1)

def degreeArgument (a : ℚ) : RationalInterval :=
  ((RationalInterval.point a).mul TrigInterval.piBounds).divNat 180

theorem degreeArgument_mem (a : ℚ) : (a:ℝ)*Real.pi/180 ∈ degreeArgument a := by
  exact RationalInterval.divNat_mem
    (RationalInterval.mul_mem (RationalInterval.mem_point a) TrigInterval.pi_mem) 180

theorem degrees_mem_of_trig_certificate {p q : ℝ} {P Q Ca Cb : RationalInterval}
    {a b : ℚ} (n : ℕ) (hp : p ∈ P) (hq : q ∈ Q)
    (ha : 0 ≤ a) (hab : a ≤ b) (hb : b ≤ 90)
    (hca : RationalInterval.Included (TrigInterval.cos n (degreeArgument a)) Ca)
    (hcb : RationalInterval.Included (TrigInterval.cos n (degreeArgument b)) Cb)
    (hg : Gates P Q Ca Cb) : slopeDegrees p q ∈ (⟨a,b⟩ : RationalInterval) :=
  degrees_mem_of_intervals hp hq ha hab hb
    (RationalInterval.mem_of_included hca (TrigInterval.cos_mem n (degreeArgument_mem a)))
    (RationalInterval.mem_of_included hcb (TrigInterval.cos_mem n (degreeArgument_mem b))) hg

end ABCFlow.BankAAcuteAngleBounds
