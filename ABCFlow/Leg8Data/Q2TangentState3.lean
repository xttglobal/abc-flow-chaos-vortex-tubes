/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2State3
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def box3 : Fin 2 → JetChecker.Box := ![![⟨(-11941 : ℚ) / 576460752303423488, (11941 : ℚ) / 576460752303423488⟩, ⟨(-21625 : ℚ) / 1152921504606846976, (2703 : ℚ) / 144115188075855872⟩, ⟨(-9769 : ℚ) / 576460752303423488, (19537 : ℚ) / 1152921504606846976⟩], ![⟨(-5000603 : ℚ) / 1152921504606846976, (2500303 : ℚ) / 576460752303423488⟩, ⟨(-2271345 : ℚ) / 576460752303423488, (2271345 : ℚ) / 576460752303423488⟩, ⟨(-1026333 : ℚ) / 288230376151711744, (4105331 : ℚ) / 1152921504606846976⟩]]

def state3 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q2.state3, box3⟩

end ABCFlow.Leg8Tangent.Q2
