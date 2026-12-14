/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3State16
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def box16 : Fin 2 → JetChecker.Box := ![![⟨(-207331 : ℚ) / 576460752303423488, (207331 : ℚ) / 576460752303423488⟩, ⟨(-73465 : ℚ) / 288230376151711744, (293857 : ℚ) / 1152921504606846976⟩, ⟨(-53077 : ℚ) / 576460752303423488, (13269 : ℚ) / 144115188075855872⟩], ![⟨(-46137 : ℚ) / 562949953421312, (94488579 : ℚ) / 1152921504606846976⟩, ⟨(-67045779 : ℚ) / 1152921504606846976, (67045783 : ℚ) / 1152921504606846976⟩, ⟨(-12082959 : ℚ) / 576460752303423488, (755185 : ℚ) / 36028797018963968⟩]]

def state16 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q3.state16, box16⟩

end ABCFlow.Leg7Tangent.Q3
