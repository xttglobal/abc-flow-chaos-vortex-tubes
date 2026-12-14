/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1State28
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def box28 : Fin 2 → JetChecker.Box := ![![⟨(-2526703 : ℚ) / 1152921504606846976, (2526719 : ℚ) / 1152921504606846976⟩, ⟨(-1853627 : ℚ) / 1152921504606846976, (1853651 : ℚ) / 1152921504606846976⟩, ⟨(-1587 : ℚ) / 4503599627370496, (406273 : ℚ) / 1152921504606846976⟩], ![⟨(-653072757 : ℚ) / 1152921504606846976, (326536367 : ℚ) / 576460752303423488⟩, ⟨(-233549061 : ℚ) / 576460752303423488, (233549047 : ℚ) / 576460752303423488⟩, ⟨(-82905617 : ℚ) / 1152921504606846976, (41452809 : ℚ) / 576460752303423488⟩]]

def state28 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q1.state28, box28⟩

end ABCFlow.Leg4Tangent.Q1
