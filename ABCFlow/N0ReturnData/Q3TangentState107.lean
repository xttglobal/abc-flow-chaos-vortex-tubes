/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3State107
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def box107 : Fin 2 → JetChecker.Box := ![![⟨(-23538974869 : ℚ) / 72057594037927936, (376623598363 : ℚ) / 1152921504606846976⟩, ⟨(-272833672381 : ℚ) / 1152921504606846976, (272833672393 : ℚ) / 1152921504606846976⟩, ⟨(-181421470023 : ℚ) / 1152921504606846976, (181421470019 : ℚ) / 1152921504606846976⟩], ![⟨(-724141860929 : ℚ) / 288230376151711744, (90517732571 : ℚ) / 36028797018963968⟩, ⟨(-1824542545901 : ℚ) / 1152921504606846976, (912271272949 : ℚ) / 576460752303423488⟩, ⟨(-1146560519297 : ℚ) / 1152921504606846976, (8957504057 : ℚ) / 9007199254740992⟩]]

def state107 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q3.state107, box107⟩

end ABCFlow.N0ReturnTangent.Q3
