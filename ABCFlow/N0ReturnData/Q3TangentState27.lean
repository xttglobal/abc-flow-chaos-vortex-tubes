/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3State27
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def box27 : Fin 2 → JetChecker.Box := ![![⟨(-2542111 : ℚ) / 1152921504606846976, (317763 : ℚ) / 144115188075855872⟩, ⟨(-960057 : ℚ) / 576460752303423488, (960065 : ℚ) / 576460752303423488⟩, ⟨(-399497 : ℚ) / 1152921504606846976, (399495 : ℚ) / 1152921504606846976⟩], ![⟨(-547159233 : ℚ) / 1152921504606846976, (547159221 : ℚ) / 1152921504606846976⟩, ⟨(-406872183 : ℚ) / 1152921504606846976, (101718043 : ℚ) / 288230376151711744⟩, ⟨(-35468683 : ℚ) / 576460752303423488, (35468683 : ℚ) / 576460752303423488⟩]]

def state27 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q3.state27, box27⟩

end ABCFlow.N0ReturnTangent.Q3
