/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State45
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box45 : Fin 2 → JetChecker.Box := ![![⟨(-209962113 : ℚ) / 1152921504606846976, (209962105 : ℚ) / 1152921504606846976⟩, ⟨(-14124161 : ℚ) / 288230376151711744, (28248323 : ℚ) / 576460752303423488⟩, ⟨(-1733303 : ℚ) / 18014398509481984, (110931385 : ℚ) / 1152921504606846976⟩], ![⟨(-6254960985 : ℚ) / 1152921504606846976, (390935061 : ℚ) / 72057594037927936⟩, ⟨(-424621735 : ℚ) / 288230376151711744, (1698486931 : ℚ) / 1152921504606846976⟩, ⟨(-107690251 : ℚ) / 36028797018963968, (3446088023 : ℚ) / 1152921504606846976⟩]]

def state45 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state45, box45⟩

end ABCFlow.Leg6Tangent.Q0
