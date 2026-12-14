/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1State15
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def box15 : Fin 2 → JetChecker.Box := ![![⟨(-178845 : ℚ) / 576460752303423488, (89423 : ℚ) / 288230376151711744⟩, ⟨(-250597 : ℚ) / 1152921504606846976, (250599 : ℚ) / 1152921504606846976⟩, ⟨(-53557 : ℚ) / 576460752303423488, (53559 : ℚ) / 576460752303423488⟩], ![⟨(-10499709 : ℚ) / 144115188075855872, (41998837 : ℚ) / 576460752303423488⟩, ⟨(-58970631 : ℚ) / 1152921504606846976, (7371329 : ℚ) / 144115188075855872⟩, ⟨(-25218339 : ℚ) / 1152921504606846976, (25218339 : ℚ) / 1152921504606846976⟩]]

def state15 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q1.state15, box15⟩

end ABCFlow.N0ReturnTangent.Q1
