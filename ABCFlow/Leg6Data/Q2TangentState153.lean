/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State153
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box153 : Fin 2 → JetChecker.Box := ![![⟨(-816410465653 : ℚ) / 288230376151711744, (3265641872917 : ℚ) / 1152921504606846976⟩, ⟨(-302250239165 : ℚ) / 1152921504606846976, (151125119613 : ℚ) / 576460752303423488⟩, ⟨(-75467565589 : ℚ) / 576460752303423488, (75467565587 : ℚ) / 576460752303423488⟩], ![⟨(-33716612949759 : ℚ) / 1152921504606846976, (16858306477997 : ℚ) / 576460752303423488⟩, ⟨(-1913531030041 : ℚ) / 1152921504606846976, (1913531030079 : ℚ) / 1152921504606846976⟩, ⟨(-906496274307 : ℚ) / 1152921504606846976, (906496274309 : ℚ) / 1152921504606846976⟩]]

def state153 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state153, box153⟩

end ABCFlow.Leg6Tangent.Q2
