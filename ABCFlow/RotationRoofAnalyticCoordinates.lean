/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.RotationRoofCoordinates
import Mathlib.Analysis.Analytic.Constructions

/-! Explicit analytic change from physical (time,angle) parameters to
target (radians,turns) parameters, for the same roof transfer and mean. -/
set_option autoImplicit false
noncomputable section
namespace ABCFlow.RotationRoofData
variable {D : CompactReturnData Circle} {ω : ℝ} (Q : RotationRoofData D ω)

def parameterCoordinates (p : ℝ × ℝ) : ℝ × ℝ :=
  (p.2+ω*((p.1+Q.transfer (Circle.exp p.2))/Q.mean),
   (p.1+Q.transfer (Circle.exp p.2))/Q.mean)

def inverseParameterCoordinates (q : ℝ × ℝ) : ℝ × ℝ :=
  (Q.mean*q.2-Q.transfer (Circle.exp (q.1-ω*q.2)),q.1-ω*q.2)

theorem inverse_parameterCoordinates (p : ℝ × ℝ) :
    Q.inverseParameterCoordinates (Q.parameterCoordinates p)=p := by
  have ha : (Q.parameterCoordinates p).1-ω*(Q.parameterCoordinates p).2=p.2 := by
    dsimp [parameterCoordinates]
    ring
  change (Q.mean*(Q.parameterCoordinates p).2-
    Q.transfer (Circle.exp ((Q.parameterCoordinates p).1-ω*(Q.parameterCoordinates p).2)),
    (Q.parameterCoordinates p).1-ω*(Q.parameterCoordinates p).2)=p
  rw [ha]
  apply Prod.ext
  · dsimp [parameterCoordinates]
    field_simp [Q.mean_pos.ne']
    ring
  · rfl

theorem parameterCoordinates_inverse (q : ℝ × ℝ) :
    Q.parameterCoordinates (Q.inverseParameterCoordinates q)=q := by
  have ht : ((Q.inverseParameterCoordinates q).1+
      Q.transfer (Circle.exp (Q.inverseParameterCoordinates q).2))/Q.mean=q.2 := by
    dsimp [inverseParameterCoordinates]
    rw [sub_add_cancel]
    exact mul_div_cancel_left₀ _ Q.mean_pos.ne'
  change ((Q.inverseParameterCoordinates q).2+ω*(((Q.inverseParameterCoordinates q).1+
      Q.transfer (Circle.exp (Q.inverseParameterCoordinates q).2))/Q.mean),
      ((Q.inverseParameterCoordinates q).1+
      Q.transfer (Circle.exp (Q.inverseParameterCoordinates q).2))/Q.mean)=q
  rw [ht]
  apply Prod.ext
  · dsimp [inverseParameterCoordinates]
    ring
  · rfl

variable (ha : ∀ u : ℝ, AnalyticAt ℝ (fun v : ℝ => Q.transfer (Circle.exp v)) u)
include ha

theorem parameterCoordinates_analytic (p : ℝ × ℝ) :
    AnalyticAt ℝ Q.parameterCoordinates p := by
  have hg : AnalyticAt ℝ (fun x : ℝ × ℝ => Q.transfer (Circle.exp x.2)) p :=
    (ha p.2).fun_comp analyticAt_snd
  have ht : AnalyticAt ℝ (fun x : ℝ × ℝ =>
      (x.1+Q.transfer (Circle.exp x.2))/Q.mean) p :=
    (analyticAt_fst.add hg).div_const
  exact (analyticAt_snd.add (analyticAt_const.mul ht)).prod ht

theorem inverseParameterCoordinates_analytic (q : ℝ × ℝ) :
    AnalyticAt ℝ Q.inverseParameterCoordinates q := by
  have hθ : AnalyticAt ℝ (fun x : ℝ × ℝ => x.1-ω*x.2) q :=
    analyticAt_fst.sub (analyticAt_const.mul analyticAt_snd)
  have hg : AnalyticAt ℝ
      (fun x : ℝ × ℝ => Q.transfer (Circle.exp (x.1-ω*x.2))) q :=
    (ha (q.1-ω*q.2)).comp_of_eq hθ rfl
  exact ((analyticAt_const.mul analyticAt_snd).sub hg).prod hθ

def parameterHomeomorph : (ℝ × ℝ) ≃ₜ (ℝ × ℝ) where
  toFun := Q.parameterCoordinates
  invFun := Q.inverseParameterCoordinates
  left_inv := Q.inverse_parameterCoordinates
  right_inv := Q.parameterCoordinates_inverse
  continuous_toFun := continuous_iff_continuousAt.mpr
    (fun p => (Q.parameterCoordinates_analytic ha p).continuousAt)
  continuous_invFun := continuous_iff_continuousAt.mpr
    (fun q => (Q.inverseParameterCoordinates_analytic ha q).continuousAt)

end ABCFlow.RotationRoofData

