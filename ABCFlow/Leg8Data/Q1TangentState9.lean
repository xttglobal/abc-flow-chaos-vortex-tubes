/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1State9
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def box9 : Fin 2 → JetChecker.Box := ![![⟨(-50787 : ℚ) / 576460752303423488, (25393 : ℚ) / 288230376151711744⟩, ⟨(-23559 : ℚ) / 288230376151711744, (94235 : ℚ) / 1152921504606846976⟩, ⟨(-69185 : ℚ) / 1152921504606846976, (34593 : ℚ) / 576460752303423488⟩], ![⟨(-22198643 : ℚ) / 1152921504606846976, (22198641 : ℚ) / 1152921504606846976⟩, ⟨(-2586691 : ℚ) / 144115188075855872, (20693529 : ℚ) / 1152921504606846976⟩, ⟨(-15228743 : ℚ) / 1152921504606846976, (15228743 : ℚ) / 1152921504606846976⟩]]

def state9 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q1.state9, box9⟩

end ABCFlow.Leg8Tangent.Q1
