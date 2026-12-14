/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1State35
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def box35 : Fin 2 → JetChecker.Box := ![![⟨(-12532633 : ℚ) / 1152921504606846976, (6266347 : ℚ) / 576460752303423488⟩, ⟨(-5360613 : ℚ) / 1152921504606846976, (2680321 : ℚ) / 576460752303423488⟩, ⟨(-1957431 : ℚ) / 1152921504606846976, (244679 : ℚ) / 144115188075855872⟩], ![⟨(-1289748413 : ℚ) / 576460752303423488, (2579496743 : ℚ) / 1152921504606846976⟩, ⟨(-923657025 : ℚ) / 1152921504606846976, (923656993 : ℚ) / 1152921504606846976⟩, ⟨(-54584963 : ℚ) / 288230376151711744, (218339851 : ℚ) / 1152921504606846976⟩]]

def state35 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q1.state35, box35⟩

end ABCFlow.Leg4Tangent.Q1
