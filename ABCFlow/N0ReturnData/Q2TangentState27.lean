/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2State27
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def box27 : Fin 2 → JetChecker.Box := ![![⟨(-79441 : ℚ) / 36028797018963968, (1271049 : ℚ) / 576460752303423488⟩, ⟨(-959893 : ℚ) / 576460752303423488, (1919771 : ℚ) / 1152921504606846976⟩, ⟨(-399385 : ℚ) / 1152921504606846976, (49923 : ℚ) / 144115188075855872⟩], ![⟨(-34195895 : ℚ) / 72057594037927936, (547134327 : ℚ) / 1152921504606846976⟩, ⟨(-50845423 : ℚ) / 144115188075855872, (50845423 : ℚ) / 144115188075855872⟩, ⟨(-35446741 : ℚ) / 576460752303423488, (17723371 : ℚ) / 288230376151711744⟩]]

def state27 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q2.state27, box27⟩

end ABCFlow.N0ReturnTangent.Q2
