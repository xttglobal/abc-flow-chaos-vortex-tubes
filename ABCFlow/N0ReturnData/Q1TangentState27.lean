/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1State27
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def box27 : Fin 2 → JetChecker.Box := ![![⟨(-1271045 : ℚ) / 576460752303423488, (2542095 : ℚ) / 1152921504606846976⟩, ⟨(-1919423 : ℚ) / 1152921504606846976, (1919433 : ℚ) / 1152921504606846976⟩, ⟨(-399269 : ℚ) / 1152921504606846976, (399269 : ℚ) / 1152921504606846976⟩], ![⟨(-547109343 : ℚ) / 1152921504606846976, (547109349 : ℚ) / 1152921504606846976⟩, ⟨(-406654439 : ℚ) / 1152921504606846976, (203327225 : ℚ) / 576460752303423488⟩, ⟨(-35424815 : ℚ) / 576460752303423488, (35424815 : ℚ) / 576460752303423488⟩]]

def state27 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q1.state27, box27⟩

end ABCFlow.N0ReturnTangent.Q1
