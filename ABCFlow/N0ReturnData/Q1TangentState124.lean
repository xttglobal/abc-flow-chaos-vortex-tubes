/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1State124
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def box124 : Fin 2 → JetChecker.Box := ![![⟨(-1029472538071 : ℚ) / 288230376151711744, (4117890153111 : ℚ) / 1152921504606846976⟩, ⟨(-430299200249 : ℚ) / 576460752303423488, (26893700015 : ℚ) / 36028797018963968⟩, ⟨(-134431566509 : ℚ) / 576460752303423488, (134431566501 : ℚ) / 576460752303423488⟩], ![⟨(-13358212384517 : ℚ) / 576460752303423488, (26716424769953 : ℚ) / 1152921504606846976⟩, ⟨(-5476351333131 : ℚ) / 1152921504606846976, (684543916645 : ℚ) / 144115188075855872⟩, ⟨(-421011986627 : ℚ) / 288230376151711744, (1684047946525 : ℚ) / 1152921504606846976⟩]]

def state124 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q1.state124, box124⟩

end ABCFlow.N0ReturnTangent.Q1
