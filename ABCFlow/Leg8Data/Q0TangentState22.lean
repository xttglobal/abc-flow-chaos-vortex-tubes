/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0State22
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def box22 : Fin 2 → JetChecker.Box := ![![⟨(-518077 : ℚ) / 576460752303423488, (1036153 : ℚ) / 1152921504606846976⟩, ⟨(-52471 : ℚ) / 72057594037927936, (839531 : ℚ) / 1152921504606846976⟩, ⟨(-165563 : ℚ) / 1152921504606846976, (82781 : ℚ) / 576460752303423488⟩], ![⟨(-222110417 : ℚ) / 1152921504606846976, (222110431 : ℚ) / 1152921504606846976⟩, ⟨(-180153895 : ℚ) / 1152921504606846976, (180153907 : ℚ) / 1152921504606846976⟩, ⟨(-8304791 : ℚ) / 288230376151711744, (1038099 : ℚ) / 36028797018963968⟩]]

def state22 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q0.state22, box22⟩

end ABCFlow.Leg8Tangent.Q0
