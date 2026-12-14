/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0State78
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def box78 : Fin 2 → JetChecker.Box := ![![⟨(-76774480275 : ℚ) / 1152921504606846976, (38387240029 : ℚ) / 576460752303423488⟩, ⟨(-42558823429 : ℚ) / 1152921504606846976, (41561351 : ℚ) / 1125899906842624⟩, ⟨(-15290857387 : ℚ) / 288230376151711744, (61163429543 : ℚ) / 1152921504606846976⟩], ![⟨(-148856486241 : ℚ) / 288230376151711744, (595425946173 : ℚ) / 1152921504606846976⟩, ⟨(-308457311505 : ℚ) / 1152921504606846976, (308457311513 : ℚ) / 1152921504606846976⟩, ⟨(-441632566151 : ℚ) / 1152921504606846976, (441632566151 : ℚ) / 1152921504606846976⟩]]

def state78 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q0.state78, box78⟩

end ABCFlow.Leg8Tangent.Q0
