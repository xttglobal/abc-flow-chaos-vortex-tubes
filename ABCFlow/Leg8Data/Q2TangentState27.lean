/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2State27
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def box27 : Fin 2 → JetChecker.Box := ![![⟨(-2705581 : ℚ) / 1152921504606846976, (1352787 : ℚ) / 576460752303423488⟩, ⟨(-2047733 : ℚ) / 1152921504606846976, (2047721 : ℚ) / 1152921504606846976⟩, ⟨(-1667 : ℚ) / 4503599627370496, (426753 : ℚ) / 1152921504606846976⟩], ![⟨(-547512947 : ℚ) / 1152921504606846976, (547512957 : ℚ) / 1152921504606846976⟩, ⟨(-102033001 : ℚ) / 288230376151711744, (408131987 : ℚ) / 1152921504606846976⟩, ⟨(-35731809 : ℚ) / 576460752303423488, (17865905 : ℚ) / 288230376151711744⟩]]

def state27 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q2.state27, box27⟩

end ABCFlow.Leg8Tangent.Q2
