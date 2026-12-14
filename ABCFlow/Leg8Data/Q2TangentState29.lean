/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2State29
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def box29 : Fin 2 → JetChecker.Box := ![![⟨(-2031979 : ℚ) / 576460752303423488, (4063947 : ℚ) / 1152921504606846976⟩, ⟨(-1446143 : ℚ) / 576460752303423488, (180767 : ℚ) / 72057594037927936⟩, ⟨(-672113 : ℚ) / 1152921504606846976, (672113 : ℚ) / 1152921504606846976⟩], ![⟨(-787489777 : ℚ) / 1152921504606846976, (787489783 : ℚ) / 1152921504606846976⟩, ⟨(-134968797 : ℚ) / 288230376151711744, (16871099 : ℚ) / 36028797018963968⟩, ⟨(-24608643 : ℚ) / 288230376151711744, (49217287 : ℚ) / 576460752303423488⟩]]

def state29 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q2.state29, box29⟩

end ABCFlow.Leg8Tangent.Q2
