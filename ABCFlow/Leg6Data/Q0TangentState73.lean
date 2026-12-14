/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State73
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box73 : Fin 2 → JetChecker.Box := ![![⟨(-1167006965 : ℚ) / 576460752303423488, (2334013855 : ℚ) / 1152921504606846976⟩, ⟨(-685078423 : ℚ) / 1152921504606846976, (342539213 : ℚ) / 576460752303423488⟩, ⟨(-727627001 : ℚ) / 1152921504606846976, (727626989 : ℚ) / 1152921504606846976⟩], ![⟨(-61012651725 : ℚ) / 1152921504606846976, (61012651633 : ℚ) / 1152921504606846976⟩, ⟨(-10982035281 : ℚ) / 1152921504606846976, (5491017639 : ℚ) / 576460752303423488⟩, ⟨(-11694283519 : ℚ) / 1152921504606846976, (11694283517 : ℚ) / 1152921504606846976⟩]]

def state73 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state73, box73⟩

end ABCFlow.Leg6Tangent.Q0
