/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2State12
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def box12 : Fin 2 → JetChecker.Box := ![![⟨(-206317 : ℚ) / 1152921504606846976, (51579 : ℚ) / 288230376151711744⟩, ⟨(-76561 : ℚ) / 576460752303423488, (76559 : ℚ) / 576460752303423488⟩, ⟨(-3189 : ℚ) / 36028797018963968, (102045 : ℚ) / 1152921504606846976⟩], ![⟨(-24191135 : ℚ) / 576460752303423488, (48382269 : ℚ) / 1152921504606846976⟩, ⟨(-2252077 : ℚ) / 72057594037927936, (18016617 : ℚ) / 576460752303423488⟩, ⟨(-24085687 : ℚ) / 1152921504606846976, (3010711 : ℚ) / 144115188075855872⟩]]

def state12 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q2.state12, box12⟩

end ABCFlow.N0ReturnTangent.Q2
