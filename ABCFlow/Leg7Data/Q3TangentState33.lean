/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3State33
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def box33 : Fin 2 → JetChecker.Box := ![![⟨(-9462057 : ℚ) / 1152921504606846976, (4731025 : ℚ) / 576460752303423488⟩, ⟨(-2805415 : ℚ) / 576460752303423488, (5610823 : ℚ) / 1152921504606846976⟩, ⟨(-210363 : ℚ) / 144115188075855872, (1682903 : ℚ) / 1152921504606846976⟩], ![⟨(-852500487 : ℚ) / 576460752303423488, (1705001007 : ℚ) / 1152921504606846976⟩, ⟨(-458971377 : ℚ) / 576460752303423488, (917942769 : ℚ) / 1152921504606846976⟩, ⟨(-98852797 : ℚ) / 576460752303423488, (98852797 : ℚ) / 576460752303423488⟩]]

def state33 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q3.state33, box33⟩

end ABCFlow.Leg7Tangent.Q3
