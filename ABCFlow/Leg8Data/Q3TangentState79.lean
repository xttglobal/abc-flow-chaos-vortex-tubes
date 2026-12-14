/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3State79
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def box79 : Fin 2 → JetChecker.Box := ![![⟨(-45507870941 : ℚ) / 576460752303423488, (11376967755 : ℚ) / 144115188075855872⟩, ⟨(-22250121151 : ℚ) / 576460752303423488, (44500242309 : ℚ) / 1152921504606846976⟩, ⟨(-17104013059 : ℚ) / 288230376151711744, (17104013057 : ℚ) / 288230376151711744⟩], ![⟨(-702283006137 : ℚ) / 1152921504606846976, (702283006383 : ℚ) / 1152921504606846976⟩, ⟨(-161750750775 : ℚ) / 576460752303423488, (323501501553 : ℚ) / 1152921504606846976⟩, ⟨(-247927227059 : ℚ) / 576460752303423488, (495854454127 : ℚ) / 1152921504606846976⟩]]

def state79 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q3.state79, box79⟩

end ABCFlow.Leg8Tangent.Q3
