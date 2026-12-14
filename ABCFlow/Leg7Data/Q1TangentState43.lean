/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1State43
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def box43 : Fin 2 → JetChecker.Box := ![![⟨(-49273757 : ℚ) / 576460752303423488, (98547135 : ℚ) / 1152921504606846976⟩, ⟨(-24135335 : ℚ) / 1152921504606846976, (12067651 : ℚ) / 576460752303423488⟩, ⟨(-7666175 : ℚ) / 576460752303423488, (15332349 : ℚ) / 1152921504606846976⟩], ![⟨(-11514645883 : ℚ) / 1152921504606846976, (11514645923 : ℚ) / 1152921504606846976⟩, ⟨(-200727789 : ℚ) / 144115188075855872, (802911157 : ℚ) / 576460752303423488⟩, ⟨(-613323223 : ℚ) / 1152921504606846976, (76665403 : ℚ) / 144115188075855872⟩]]

def state43 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q1.state43, box43⟩

end ABCFlow.Leg7Tangent.Q1
