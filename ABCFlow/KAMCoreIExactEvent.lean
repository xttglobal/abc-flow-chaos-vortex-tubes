/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMCoreIExactQuarter

/-! Exact real event correction at the retained closing point. -/
set_option autoImplicit false
noncomputable section
namespace ABCFlow.KAM.CoreIExactEvent
open ScaledFlowJointInterval hiding derivative joint2 joint3

structure Context where
  pi : ℝ
  S : Space
  C : Space
  F : Space

def derivative (C : Context) (v : Space) : Space := fun i =>
  C.C (sinIndex i) * v (sinIndex i) - C.S (cosIndex i) * v (cosIndex i)
def secondDerivative (C : Context) (u v : Space) : Space := fun i =>
  C.pi * (-C.S (sinIndex i) * u (sinIndex i) * v (sinIndex i) -
    C.C (cosIndex i) * u (cosIndex i) * v (cosIndex i))
def actual (m : Plane) : Context :=
  ⟨Real.pi, fun i => Real.sin ((Real.pi • chart .i m) i),
    fun i => Real.cos ((Real.pi • chart .i m) i), scaledField (chart .i m)⟩

theorem derivative_actual (m : Plane) (u : Space) :
    derivative (actual m) u = jacobian (Real.pi • chart .i m) u := by
  ext i
  fin_cases i <;> simp [derivative,actual,sinIndex,cosIndex,jacobian_apply]
theorem second_actual (m : Plane) (u v : Space) :
    secondDerivative (actual m) u v = Real.pi • hessian (Real.pi • chart .i m) u v := by
  ext i
  fin_cases i <;> simp [secondDerivative,actual,sinIndex,cosIndex,hessian_apply] <;> ring

def joint2 (C : Context) (a : ℝ) (u : Space) (b : ℝ) (v : Space) : Space :=
  a • derivative C v + b • derivative C u + (a*b) • derivative C C.F
def joint3 (C : Context) (c : ℝ) (w : Space) (a : ℝ) (u : Space) (b : ℝ) (v : Space) : Space :=
  let y := c • C.F + w
  c • secondDerivative C u v +
  a • (secondDerivative C y v + derivative C (c • derivative C v)) +
  b • (secondDerivative C y u + derivative C (c • derivative C u)) +
  (a*b) • (secondDerivative C y C.F + derivative C (derivative C y))
def time (C : Context) (u : Space) : ℝ := -u 0 / C.F 0
def project (C : Context) (u : Space) : Plane :=
  ![u 1 + time C u * C.F 1,u 2 + time C u * C.F 2]
def remainder2 (C : Context) (u v h : Space) : Space :=
  h + joint2 C (time C u) u (time C v) v
def remainder3 (C : Context) (w u v hwu hwv huv k : Space) : Space :=
  k + joint3 C (time C w) w (time C u) u (time C v) v +
    joint2 C (time C (remainder2 C w u hwu)) hwu (time C v) v +
    joint2 C (time C u) u (time C (remainder2 C w v hwv)) hwv +
    joint2 C (time C w) w (time C (remainder2 C u v huv)) huv

variable {m : Plane} {T : ℝ}
variable (hc : scaledFlow T (chart .i m) = chart .i m + scaledDeck (winding .i))
include hc

theorem joint2_actual (a : ℝ) (u : Space) (b : ℝ) (v : Space) :
    joint2 (actual m) a u b v = ReturnEventJet.joint2 .i T m (a,u) (b,v) := by
  rw [ReturnEventJet.joint2,scaledFlow_joint_second_zero]
  simp only [CoreIEventBounds.closing_point hc,jacobian_deck]
  have hf : scaledField (ReturnEventJet.endpoint .i T m) = scaledField (chart .i m) :=
    CoreIEventBounds.closing_field hc
  rw [hf]
  simp only [joint2,derivative_actual]
  rfl

theorem joint3_actual (c : ℝ) (w : Space) (a : ℝ) (u : Space) (b : ℝ) (v : Space) :
    joint3 (actual m) c w a u b v = ReturnEventJet.joint3 .i T m (c,w) (a,u) (b,v) := by
  rw [ReturnEventJet.joint3,scaledFlow_joint_third_zero]
  simp only [CoreIEventBounds.closing_point hc,jacobian_deck,hessian_deck]
  have hf : scaledField (ReturnEventJet.endpoint .i T m) = scaledField (chart .i m) :=
    CoreIEventBounds.closing_field hc
  rw [hf]
  simp only [joint3,derivative_actual,second_actual]
  rfl

theorem time_actual (u : Space) :
    time (actual m) u = -normal .i u / ReturnEventJet.speed .i T m := by
  rw [ReturnEventJet.speed,CoreIEventBounds.closing_field hc]
  rfl
theorem project_actual (u : Space) :
    project (actual m) u = sectionCoordinates .i
      (u + (-normal .i u / ReturnEventJet.speed .i T m) • ReturnEventJet.velocity .i T m) := by
  rw [ReturnEventJet.speed,CoreIEventBounds.closing_field hc]
  ext i
  fin_cases i <;> rfl
theorem remainder2_actual (u v : Plane) :
    remainder2 (actual m) (ReturnEventJet.source1 .i T m u)
      (ReturnEventJet.source1 .i T m v) (ReturnEventJet.source2 .i T m u v) =
        ReturnEventJet.remainder2 .i T m u v := by
  simp only [remainder2,joint2_actual hc,time_actual hc,ReturnEventJet.remainder2,
    ReturnEventJet.graph1,ReturnEventJet.time1]
theorem remainder3_actual (w u v : Plane) :
    remainder3 (actual m) (ReturnEventJet.source1 .i T m w)
      (ReturnEventJet.source1 .i T m u) (ReturnEventJet.source1 .i T m v)
      (ReturnEventJet.source2 .i T m w u) (ReturnEventJet.source2 .i T m w v)
      (ReturnEventJet.source2 .i T m u v) (ReturnEventJet.source3 .i T m w u v) =
        ReturnEventJet.remainder3 .i T m w u v := by
  simp only [remainder3,joint3_actual hc,joint2_actual hc,remainder2_actual hc,
    time_actual hc,ReturnEventJet.remainder3,ReturnEventJet.graph1,ReturnEventJet.graph2,
    ReturnEventJet.time1,ReturnEventJet.time2]

theorem actual_return_packet (N : AnalyticAreaReturnNeighborhood .i m T) (hJ : EventJetData N)
    (w u v : Plane) :
    fderiv ℝ N.returnMap m u = project (actual m) (ReturnEventJet.source1 .i T m u) ∧
    LocalJet.second N.returnMap m u v = project (actual m)
      (remainder2 (actual m) (ReturnEventJet.source1 .i T m u)
        (ReturnEventJet.source1 .i T m v) (ReturnEventJet.source2 .i T m u v)) ∧
    LocalJet.third N.returnMap m w u v = project (actual m)
      (remainder3 (actual m) (ReturnEventJet.source1 .i T m w)
        (ReturnEventJet.source1 .i T m u) (ReturnEventJet.source1 .i T m v)
        (ReturnEventJet.source2 .i T m w u) (ReturnEventJet.source2 .i T m w v)
        (ReturnEventJet.source2 .i T m u v) (ReturnEventJet.source3 .i T m w u v)) := by
  rw [remainder2_actual hc,remainder3_actual hc]
  simp only [project_actual hc,LocalJet.second_eq_iterated,LocalJet.third_eq_iterated]
  exact ⟨(hJ.first u).2,(hJ.second u v).2,(hJ.third w u v).2⟩

end ABCFlow.KAM.CoreIExactEvent
