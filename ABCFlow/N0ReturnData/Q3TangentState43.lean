/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3State43
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def box43 : Fin 2 → JetChecker.Box := ![![⟨(-2898321 : ℚ) / 36028797018963968, (5796645 : ℚ) / 72057594037927936⟩, ⟨(-1307095 : ℚ) / 72057594037927936, (20913535 : ℚ) / 1152921504606846976⟩, ⟨(-3533169 : ℚ) / 288230376151711744, (14132675 : ℚ) / 1152921504606846976⟩], ![⟨(-2738960955 : ℚ) / 288230376151711744, (10955843659 : ℚ) / 1152921504606846976⟩, ⟨(-1287603157 : ℚ) / 1152921504606846976, (643801571 : ℚ) / 576460752303423488⟩, ⟨(-255245341 : ℚ) / 576460752303423488, (127622671 : ℚ) / 288230376151711744⟩]]

def state43 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q3.state43, box43⟩

end ABCFlow.N0ReturnTangent.Q3
