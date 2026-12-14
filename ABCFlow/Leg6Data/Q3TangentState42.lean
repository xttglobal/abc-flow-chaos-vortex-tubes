/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State42
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box42 : Fin 2 → JetChecker.Box := ![![⟨(-35285523 : ℚ) / 288230376151711744, (70571043 : ℚ) / 576460752303423488⟩, ⟨(-70491057 : ℚ) / 1152921504606846976, (17622769 : ℚ) / 288230376151711744⟩, ⟨(-74088057 : ℚ) / 1152921504606846976, (37044025 : ℚ) / 576460752303423488⟩], ![⟨(-4125836335 : ℚ) / 1152921504606846976, (2062918169 : ℚ) / 576460752303423488⟩, ⟨(-262991031 : ℚ) / 144115188075855872, (262991031 : ℚ) / 144115188075855872⟩, ⟨(-1148000675 : ℚ) / 576460752303423488, (2296001353 : ℚ) / 1152921504606846976⟩]]

def state42 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state42, box42⟩

end ABCFlow.Leg6Tangent.Q3
