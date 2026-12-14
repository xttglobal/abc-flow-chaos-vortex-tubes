/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1State8
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def box8 : Fin 2 → JetChecker.Box := ![![⟨(-2215 : ℚ) / 36028797018963968, (70879 : ℚ) / 1152921504606846976⟩, ⟨(-35343 : ℚ) / 576460752303423488, (35343 : ℚ) / 576460752303423488⟩, ⟨(-50897 : ℚ) / 1152921504606846976, (50901 : ℚ) / 1152921504606846976⟩], ![⟨(-2052237 : ℚ) / 144115188075855872, (8208949 : ℚ) / 576460752303423488⟩, ⟨(-1028801 : ℚ) / 72057594037927936, (16460815 : ℚ) / 1152921504606846976⟩, ⟨(-11877417 : ℚ) / 1152921504606846976, (5938709 : ℚ) / 576460752303423488⟩]]

def state8 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q1.state8, box8⟩

end ABCFlow.N0ReturnTangent.Q1
