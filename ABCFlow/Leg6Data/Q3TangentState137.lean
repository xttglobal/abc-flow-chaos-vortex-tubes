/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State137
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box137 : Fin 2 → JetChecker.Box := ![![⟨(-224166320761 : ℚ) / 576460752303423488, (448332640845 : ℚ) / 1152921504606846976⟩, ⟨(-4584391295 : ℚ) / 36028797018963968, (36675130359 : ℚ) / 288230376151711744⟩, ⟨(-148213023889 : ℚ) / 1152921504606846976, (148213023891 : ℚ) / 1152921504606846976⟩], ![⟨(-5514217783665 : ℚ) / 1152921504606846976, (5514217783513 : ℚ) / 1152921504606846976⟩, ⟨(-558236766693 : ℚ) / 576460752303423488, (1116473533353 : ℚ) / 1152921504606846976⟩, ⟨(-233381999153 : ℚ) / 288230376151711744, (933527996605 : ℚ) / 1152921504606846976⟩]]

def state137 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state137, box137⟩

end ABCFlow.Leg6Tangent.Q3
