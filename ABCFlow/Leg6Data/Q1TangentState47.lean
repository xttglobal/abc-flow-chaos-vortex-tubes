/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State47
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box47 : Fin 2 → JetChecker.Box := ![![⟨(-283197027 : ℚ) / 1152921504606846976, (283197027 : ℚ) / 1152921504606846976⟩, ⟨(-25156997 : ℚ) / 576460752303423488, (25156993 : ℚ) / 576460752303423488⟩, ⟨(-67358743 : ℚ) / 576460752303423488, (67358741 : ℚ) / 576460752303423488⟩], ![⟨(-8505301101 : ℚ) / 1152921504606846976, (8505301065 : ℚ) / 1152921504606846976⟩, ⟨(-1518845007 : ℚ) / 1152921504606846976, (1518845027 : ℚ) / 1152921504606846976⟩, ⟨(-2092242089 : ℚ) / 576460752303423488, (2092242091 : ℚ) / 576460752303423488⟩]]

def state47 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state47, box47⟩

end ABCFlow.Leg6Tangent.Q1
