/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1State89
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def box89 : Fin 2 → JetChecker.Box := ![![⟨(-209889474717 : ℚ) / 576460752303423488, (209889474813 : ℚ) / 576460752303423488⟩, ⟨(-88731259263 : ℚ) / 1152921504606846976, (88731259261 : ℚ) / 1152921504606846976⟩, ⟨(-3341588889 : ℚ) / 72057594037927936, (53465422227 : ℚ) / 1152921504606846976⟩], ![⟨(-790225032575 : ℚ) / 288230376151711744, (1580450065787 : ℚ) / 576460752303423488⟩, ⟨(-640074005433 : ℚ) / 1152921504606846976, (640074005415 : ℚ) / 1152921504606846976⟩, ⟨(-384963945775 : ℚ) / 1152921504606846976, (384963945785 : ℚ) / 1152921504606846976⟩]]

def state89 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q1.state89, box89⟩

end ABCFlow.Leg8Tangent.Q1
