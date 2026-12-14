/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State42
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box42 : Fin 2 → JetChecker.Box := ![![⟨(-141196201 : ℚ) / 1152921504606846976, (141196199 : ℚ) / 1152921504606846976⟩, ⟨(-70528419 : ℚ) / 1152921504606846976, (70528413 : ℚ) / 1152921504606846976⟩, ⟨(-74108743 : ℚ) / 1152921504606846976, (1157949 : ℚ) / 18014398509481984⟩], ![⟨(-2064172605 : ℚ) / 576460752303423488, (2064172607 : ℚ) / 576460752303423488⟩, ⟨(-2105526633 : ℚ) / 1152921504606846976, (1052763315 : ℚ) / 576460752303423488⟩, ⟨(-2297219321 : ℚ) / 1152921504606846976, (2297219319 : ℚ) / 1152921504606846976⟩]]

def state42 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state42, box42⟩

end ABCFlow.Leg6Tangent.Q2
