/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2State123
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def box123 : Fin 2 → JetChecker.Box := ![![⟨(-3160501974221 : ℚ) / 1152921504606846976, (3160501975481 : ℚ) / 1152921504606846976⟩, ⟨(-800451175859 : ℚ) / 1152921504606846976, (400225587937 : ℚ) / 576460752303423488⟩, ⟨(-259667113163 : ℚ) / 1152921504606846976, (129833556587 : ℚ) / 576460752303423488⟩], ![⟨(-22261711567535 : ℚ) / 1152921504606846976, (22261711567407 : ℚ) / 1152921504606846976⟩, ⟨(-5528725381047 : ℚ) / 1152921504606846976, (5528725381063 : ℚ) / 1152921504606846976⟩, ⟨(-882651823625 : ℚ) / 576460752303423488, (441325911813 : ℚ) / 288230376151711744⟩]]

def state123 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q2.state123, box123⟩

end ABCFlow.Leg2Tangent.Q2
