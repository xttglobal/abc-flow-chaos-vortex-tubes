/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2State15
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def box15 : Fin 2 → JetChecker.Box := ![![⟨(-380789 : ℚ) / 1152921504606846976, (380789 : ℚ) / 1152921504606846976⟩, ⟨(-266409 : ℚ) / 1152921504606846976, (266407 : ℚ) / 1152921504606846976⟩, ⟨(-56945 : ℚ) / 576460752303423488, (113891 : ℚ) / 1152921504606846976⟩], ![⟨(-83978829 : ℚ) / 1152921504606846976, (41989419 : ℚ) / 576460752303423488⟩, ⟨(-29437395 : ℚ) / 576460752303423488, (1839837 : ℚ) / 36028797018963968⟩, ⟨(-12591467 : ℚ) / 576460752303423488, (3147867 : ℚ) / 144115188075855872⟩]]

def state15 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q2.state15, box15⟩

end ABCFlow.Leg8Tangent.Q2
