/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3State58
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def box58 : Fin 2 → JetChecker.Box := ![![⟨(-753127569 : ℚ) / 288230376151711744, (3012510267 : ℚ) / 1152921504606846976⟩, ⟨(-1391000773 : ℚ) / 1152921504606846976, (173875097 : ℚ) / 144115188075855872⟩, ⟨(-1209346785 : ℚ) / 1152921504606846976, (37792087 : ℚ) / 36028797018963968⟩], ![⟨(-129087860519 : ℚ) / 1152921504606846976, (64543929627 : ℚ) / 576460752303423488⟩, ⟨(-3780192005 : ℚ) / 288230376151711744, (15120768013 : ℚ) / 1152921504606846976⟩, ⟨(-12726154499 : ℚ) / 1152921504606846976, (12726154499 : ℚ) / 1152921504606846976⟩]]

def state58 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q3.state58, box58⟩

end ABCFlow.Leg2Tangent.Q3
