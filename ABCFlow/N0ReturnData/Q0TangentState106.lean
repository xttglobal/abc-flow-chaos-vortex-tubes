/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0State106
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def box106 : Fin 2 → JetChecker.Box := ![![⟨(-399531836455 : ℚ) / 1152921504606846976, (399531836341 : ℚ) / 1152921504606846976⟩, ⟨(-131753748317 : ℚ) / 576460752303423488, (263507496645 : ℚ) / 1152921504606846976⟩, ⟨(-73548285763 : ℚ) / 576460752303423488, (147096571519 : ℚ) / 1152921504606846976⟩], ![⟨(-770977535923 : ℚ) / 288230376151711744, (96372192005 : ℚ) / 36028797018963968⟩, ⟨(-878439578437 : ℚ) / 576460752303423488, (439219789219 : ℚ) / 288230376151711744⟩, ⟨(-463229692207 : ℚ) / 576460752303423488, (231614846105 : ℚ) / 288230376151711744⟩]]

def state106 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q0.state106, box106⟩

end ABCFlow.N0ReturnTangent.Q0
