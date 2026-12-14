/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2State15
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def box15 : Fin 2 → JetChecker.Box := ![![⟨(-154515 : ℚ) / 576460752303423488, (309029 : ℚ) / 1152921504606846976⟩, ⟨(-216487 : ℚ) / 1152921504606846976, (216485 : ℚ) / 1152921504606846976⟩, ⟨(-92525 : ℚ) / 1152921504606846976, (92523 : ℚ) / 1152921504606846976⟩], ![⟨(-41897889 : ℚ) / 576460752303423488, (10474473 : ℚ) / 144115188075855872⟩, ⟨(-58821965 : ℚ) / 1152921504606846976, (29410981 : ℚ) / 576460752303423488⟩, ⟨(-25148433 : ℚ) / 1152921504606846976, (25148435 : ℚ) / 1152921504606846976⟩]]

def state15 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q2.state15, box15⟩

end ABCFlow.Leg3Tangent.Q2
