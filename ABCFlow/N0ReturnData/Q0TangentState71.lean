/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0State71
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def box71 : Fin 2 → JetChecker.Box := ![![⟨(-9052305675 : ℚ) / 576460752303423488, (565769103 : ℚ) / 36028797018963968⟩, ⟨(-28662239083 : ℚ) / 1152921504606846976, (28662239081 : ℚ) / 1152921504606846976⟩, ⟨(-22527878443 : ℚ) / 1152921504606846976, (22527878439 : ℚ) / 1152921504606846976⟩], ![⟨(-12358252915 : ℚ) / 72057594037927936, (24716505861 : ℚ) / 144115188075855872⟩, ⟨(-111964831837 : ℚ) / 576460752303423488, (111964831837 : ℚ) / 576460752303423488⟩, ⟨(-174848442067 : ℚ) / 1152921504606846976, (43712110517 : ℚ) / 288230376151711744⟩]]

def state71 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q0.state71, box71⟩

end ABCFlow.N0ReturnTangent.Q0
