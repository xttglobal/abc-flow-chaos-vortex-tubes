/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0State75
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def box75 : Fin 2 → JetChecker.Box := ![![⟨(-19666657597 : ℚ) / 576460752303423488, (19666657577 : ℚ) / 576460752303423488⟩, ⟨(-9184383833 : ℚ) / 288230376151711744, (36737535327 : ℚ) / 1152921504606846976⟩, ⟨(-35912695337 : ℚ) / 1152921504606846976, (35912695333 : ℚ) / 1152921504606846976⟩], ![⟨(-10799978685 : ℚ) / 36028797018963968, (345599318095 : ℚ) / 1152921504606846976⟩, ⟨(-4468996021 : ℚ) / 18014398509481984, (286015745345 : ℚ) / 1152921504606846976⟩, ⟨(-139006514325 : ℚ) / 576460752303423488, (69503257163 : ℚ) / 288230376151711744⟩]]

def state75 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q0.state75, box75⟩

end ABCFlow.N0ReturnTangent.Q0
