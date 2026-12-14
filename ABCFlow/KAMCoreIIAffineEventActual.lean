/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMEventJointInterval

/-! Exact real operations used by the correlated core-II event evaluator.
The trigonometric coefficients are evaluated at the same actual source; using
them at the return event requires the explicit deck closure below. -/
set_option autoImplicit false
noncomputable section
namespace ABCFlow.KAM.CoreIIEventFormula

structure Context where
  P : ℝ
  S : Space
  C : Space
  F : Space
  speed : ℝ

def derivative (E : Context) (V : Space) : Space :=
  ![E.C 2*V 2-E.S 1*V 1, E.C 0*V 0-E.S 2*V 2,
    E.C 1*V 1-E.S 0*V 0]

def secondDerivative (E : Context) (V W : Space) : Space :=
  E.P • ![-E.S 2*V 2*W 2-E.C 1*V 1*W 1,
    -E.S 0*V 0*W 0-E.C 2*V 2*W 2,
    -E.S 1*V 1*W 1-E.C 0*V 0*W 0]

def time (E : Context) (V : Space) : ℝ := (-coreIIEvent V*E.P)/E.speed

def joint2 (E : Context) (a : ℝ) (U : Space) (b : ℝ) (V : Space) : Space :=
  a • derivative E V+b • derivative E U+(a*b) • derivative E E.F

def joint3 (E : Context) (c : ℝ) (W : Space) (a : ℝ) (U : Space)
    (b : ℝ) (V : Space) : Space :=
  let Y := c • E.F+W
  c • secondDerivative E U V+
    a • (secondDerivative E Y V+derivative E (c • derivative E V))+
    b • (secondDerivative E Y U+derivative E (c • derivative E U))+
    (a*b) • (secondDerivative E Y E.F+derivative E (derivative E Y))

def actual (m : Plane) : Context where
  P := Real.pi
  S := fun i => Real.sin ((Real.pi • chart .ii m) i)
  C := fun i => Real.cos ((Real.pi • chart .ii m) i)
  F := scaledField (chart .ii m)
  speed := coreIIEvent (field (Real.pi • chart .ii m))

theorem derivative_actual (m : Plane) (V : Space) :
    derivative (actual m) V=jacobian (Real.pi • chart .ii m) V := by
  ext i
  fin_cases i <;> simp [derivative,actual,jacobian_apply]

theorem secondDerivative_actual (m : Plane) (V W : Space) :
    secondDerivative (actual m) V W=Real.pi • hessian (Real.pi • chart .ii m) V W := by
  ext i
  fin_cases i <;> simp [secondDerivative,actual,hessian_apply]

theorem closing_point {m : Plane} {T : ℝ}
    (hclose : scaledFlow T (chart .ii m)=chart .ii m+scaledDeck (winding .ii)) :
    Real.pi • ReturnEventJet.endpoint .ii T m=
      Real.pi • chart .ii m+deck (winding .ii) := by
  rw [ReturnEventJet.endpoint,fixedTimeSource,hclose,smul_add,pi_smul_scaledDeck]

theorem closing_field {m : Plane} {T : ℝ}
    (hclose : scaledFlow T (chart .ii m)=chart .ii m+scaledDeck (winding .ii)) :
    scaledField (ReturnEventJet.endpoint .ii T m)=scaledField (chart .ii m) := by
  rw [ReturnEventJet.endpoint,fixedTimeSource,hclose,scaledField_deck]

theorem closed_joint2 {m : Plane} {T : ℝ}
    (hclose : scaledFlow T (chart .ii m)=chart .ii m+scaledDeck (winding .ii))
    (a : ℝ) (U : Space) (b : ℝ) (V : Space) :
    ReturnEventJet.joint2 .ii T m (a,U) (b,V)=joint2 (actual m) a U b V := by
  rw [ReturnEventJet.joint2,scaledFlow_joint_second_zero]
  simp only [closing_point hclose,jacobian_deck,closing_field hclose,
    joint2,derivative_actual]
  rfl

theorem closed_joint3 {m : Plane} {T : ℝ}
    (hclose : scaledFlow T (chart .ii m)=chart .ii m+scaledDeck (winding .ii))
    (c : ℝ) (W : Space) (a : ℝ) (U : Space) (b : ℝ) (V : Space) :
    ReturnEventJet.joint3 .ii T m (c,W) (a,U) (b,V)=
      joint3 (actual m) c W a U b V := by
  rw [ReturnEventJet.joint3,scaledFlow_joint_third_zero]
  simp only [closing_point hclose,jacobian_deck,hessian_deck,closing_field hclose,
    joint3,derivative_actual,secondDerivative_actual]
  rfl

theorem time_actual (m : Plane) (V : Space)
    (hs : coreIIEvent (field (Real.pi • chart .ii m)) ≠ 0) :
    -normal .ii V / normal .ii (Real.pi⁻¹ • field (Real.pi • chart .ii m))=
      time (actual m) V :=
  RawReturnProjection.time_functional _ _ hs

theorem time1_actual {m : Plane} {T : ℝ}
    (hclose : scaledFlow T (chart .ii m)=chart .ii m+scaledDeck (winding .ii))
    (hs : coreIIEvent (field (Real.pi • chart .ii m)) ≠ 0) (v : Plane) :
    ReturnEventJet.time1 .ii T m v=
      time (actual m) (ReturnEventJet.source1 .ii T m v) := by
  rw [ReturnEventJet.time1,ReturnEventJet.speed,RawReturnProjection.closing_velocity hclose]
  exact time_actual m _ hs

theorem time2_actual {m : Plane} {T : ℝ}
    (hclose : scaledFlow T (chart .ii m)=chart .ii m+scaledDeck (winding .ii))
    (hs : coreIIEvent (field (Real.pi • chart .ii m)) ≠ 0) (u v : Plane) :
    ReturnEventJet.time2 .ii T m u v=
      time (actual m) (ReturnEventJet.source2 .ii T m u v+
        joint2 (actual m) (ReturnEventJet.time1 .ii T m u) (ReturnEventJet.source1 .ii T m u)
          (ReturnEventJet.time1 .ii T m v) (ReturnEventJet.source1 .ii T m v)) := by
  rw [ReturnEventJet.time2,ReturnEventJet.speed,RawReturnProjection.closing_velocity hclose,
    time_actual m _ hs,ReturnEventJet.remainder2]
  simp only [ReturnEventJet.graph1,closed_joint2 hclose]

theorem second_axis {m : Plane} {T : ℝ}
    (N : AnalyticAreaReturnNeighborhood .ii m T) (hJ : EventJetData N)
    (hclose : scaledFlow T (chart .ii m)=chart .ii m+scaledDeck (winding .ii))
    (a b i : Fin 2) :
    LocalJet.second N.returnMap m (fluxAxis a) (fluxAxis b) i=
      Real.pi*KAMCoreIIFrameTrace.dot (RawReturnProjection.row (field (Real.pi • chart .ii m)) i)
        (flowHessian T (Real.pi • chart .ii m) (![e₁ .ii,e₂ .ii] a) (![e₁ .ii,e₂ .ii] b))+
      KAMCoreIIFrameTrace.dot (RawReturnProjection.row (field (Real.pi • chart .ii m)) i)
        (joint2 (actual m) (ReturnEventJet.time1 .ii T m (fluxAxis a))
          (ReturnEventJet.source1 .ii T m (fluxAxis a))
          (ReturnEventJet.time1 .ii T m (fluxAxis b)) (ReturnEventJet.source1 .ii T m (fluxAxis b))) := by
  rw [RawReturnProjection.second_axis N hJ hclose]
  simp only [ReturnEventJet.graph1,closed_joint2 hclose]

theorem third_axis {m : Plane} {T : ℝ}
    (N : AnalyticAreaReturnNeighborhood .ii m T) (hJ : EventJetData N)
    (hclose : scaledFlow T (chart .ii m)=chart .ii m+scaledDeck (winding .ii))
    (w u v i : Fin 2) :
    LocalJet.third N.returnMap m (fluxAxis w) (fluxAxis u) (fluxAxis v) i=
      (((Real.pi^2*KAMCoreIIFrameTrace.dot (RawReturnProjection.row (field (Real.pi • chart .ii m)) i)
        (flowThirdDerivative T (Real.pi • chart .ii m)
          (![e₁ .ii,e₂ .ii] w) (![e₁ .ii,e₂ .ii] u) (![e₁ .ii,e₂ .ii] v))+
        KAMCoreIIFrameTrace.dot (RawReturnProjection.row (field (Real.pi • chart .ii m)) i)
          (joint3 (actual m)
            (ReturnEventJet.time1 .ii T m (fluxAxis w)) (ReturnEventJet.source1 .ii T m (fluxAxis w))
            (ReturnEventJet.time1 .ii T m (fluxAxis u)) (ReturnEventJet.source1 .ii T m (fluxAxis u))
            (ReturnEventJet.time1 .ii T m (fluxAxis v)) (ReturnEventJet.source1 .ii T m (fluxAxis v))))+
        KAMCoreIIFrameTrace.dot (RawReturnProjection.row (field (Real.pi • chart .ii m)) i)
          (joint2 (actual m)
            (ReturnEventJet.time2 .ii T m (fluxAxis w) (fluxAxis u))
            (ReturnEventJet.source2 .ii T m (fluxAxis w) (fluxAxis u))
            (ReturnEventJet.time1 .ii T m (fluxAxis v)) (ReturnEventJet.source1 .ii T m (fluxAxis v))))+
        KAMCoreIIFrameTrace.dot (RawReturnProjection.row (field (Real.pi • chart .ii m)) i)
          (joint2 (actual m)
            (ReturnEventJet.time1 .ii T m (fluxAxis u)) (ReturnEventJet.source1 .ii T m (fluxAxis u))
            (ReturnEventJet.time2 .ii T m (fluxAxis w) (fluxAxis v))
            (ReturnEventJet.source2 .ii T m (fluxAxis w) (fluxAxis v))))+
        KAMCoreIIFrameTrace.dot (RawReturnProjection.row (field (Real.pi • chart .ii m)) i)
          (joint2 (actual m)
            (ReturnEventJet.time1 .ii T m (fluxAxis w)) (ReturnEventJet.source1 .ii T m (fluxAxis w))
            (ReturnEventJet.time2 .ii T m (fluxAxis u) (fluxAxis v))
            (ReturnEventJet.source2 .ii T m (fluxAxis u) (fluxAxis v))) := by
  rw [RawReturnProjection.third_axis N hJ hclose]
  simp only [ReturnEventJet.graph1,ReturnEventJet.graph2,closed_joint2 hclose,closed_joint3 hclose]

end ABCFlow.KAM.CoreIIEventFormula
