/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3State13
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def box13 : Fin 2 → JetChecker.Box := ![![⟨(-220355 : ℚ) / 1152921504606846976, (3443 : ℚ) / 18014398509481984⟩, ⟨(-156661 : ℚ) / 1152921504606846976, (156663 : ℚ) / 1152921504606846976⟩, ⟨(-92455 : ℚ) / 1152921504606846976, (92455 : ℚ) / 1152921504606846976⟩], ![⟨(-59740907 : ℚ) / 1152921504606846976, (59740909 : ℚ) / 1152921504606846976⟩, ⟨(-42605517 : ℚ) / 1152921504606846976, (42605511 : ℚ) / 1152921504606846976⟩, ⟨(-25212001 : ℚ) / 1152921504606846976, (25211999 : ℚ) / 1152921504606846976⟩]]

def state13 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q3.state13, box13⟩

end ABCFlow.Leg3Tangent.Q3
