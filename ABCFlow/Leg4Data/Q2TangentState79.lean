/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2State79
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def box79 : Fin 2 → JetChecker.Box := ![![⟨(-16253900491 : ℚ) / 288230376151711744, (65015602007 : ℚ) / 1152921504606846976⟩, ⟨(-37205019449 : ℚ) / 1152921504606846976, (4650627431 : ℚ) / 144115188075855872⟩, ⟨(-53556313937 : ℚ) / 1152921504606846976, (53556313941 : ℚ) / 1152921504606846976⟩], ![⟨(-578507055975 : ℚ) / 1152921504606846976, (578507056081 : ℚ) / 1152921504606846976⟩, ⟨(-305387608721 : ℚ) / 1152921504606846976, (152693804363 : ℚ) / 576460752303423488⟩, ⟨(-218883272825 : ℚ) / 576460752303423488, (437766545643 : ℚ) / 1152921504606846976⟩]]

def state79 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q2.state79, box79⟩

end ABCFlow.Leg4Tangent.Q2
