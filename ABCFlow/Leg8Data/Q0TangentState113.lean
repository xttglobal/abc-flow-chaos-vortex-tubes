/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0State113
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def box113 : Fin 2 → JetChecker.Box := ![![⟨(-64559613347 : ℚ) / 144115188075855872, (258238453233 : ℚ) / 576460752303423488⟩, ⟨(-651330793477 : ℚ) / 1152921504606846976, (325665396737 : ℚ) / 576460752303423488⟩, ⟨(-481208738013 : ℚ) / 1152921504606846976, (240604368999 : ℚ) / 576460752303423488⟩], ![⟨(-1682712177729 : ℚ) / 576460752303423488, (3365424357147 : ℚ) / 1152921504606846976⟩, ⟨(-3912765988905 : ℚ) / 1152921504606846976, (1956382994457 : ℚ) / 576460752303423488⟩, ⟨(-2814568757665 : ℚ) / 1152921504606846976, (2814568757673 : ℚ) / 1152921504606846976⟩]]

def state113 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q0.state113, box113⟩

end ABCFlow.Leg8Tangent.Q0
