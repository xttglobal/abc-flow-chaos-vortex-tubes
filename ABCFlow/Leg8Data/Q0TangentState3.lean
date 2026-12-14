/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0State3
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def box3 : Fin 2 → JetChecker.Box := ![![⟨(-23887 : ℚ) / 1152921504606846976, (11943 : ℚ) / 576460752303423488⟩, ⟨(-2703 : ℚ) / 144115188075855872, (21623 : ℚ) / 1152921504606846976⟩, ⟨(-1221 : ℚ) / 72057594037927936, (1221 : ℚ) / 72057594037927936⟩], ![⟨(-5001089 : ℚ) / 1152921504606846976, (2500545 : ℚ) / 576460752303423488⟩, ⟨(-2271353 : ℚ) / 576460752303423488, (2271353 : ℚ) / 576460752303423488⟩, ⟨(-2052627 : ℚ) / 576460752303423488, (4105255 : ℚ) / 1152921504606846976⟩]]

def state3 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q0.state3, box3⟩

end ABCFlow.Leg8Tangent.Q0
