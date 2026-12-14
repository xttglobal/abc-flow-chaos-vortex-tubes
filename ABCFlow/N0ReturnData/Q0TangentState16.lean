/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0State16
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def box16 : Fin 2 → JetChecker.Box := ![![⟨(-101907 : ℚ) / 288230376151711744, (203815 : ℚ) / 576460752303423488⟩, ⟨(-18355 : ℚ) / 72057594037927936, (293679 : ℚ) / 1152921504606846976⟩, ⟨(-105835 : ℚ) / 1152921504606846976, (52917 : ℚ) / 576460752303423488⟩], ![⟨(-95614139 : ℚ) / 1152921504606846976, (47807071 : ℚ) / 576460752303423488⟩, ⟨(-68982251 : ℚ) / 1152921504606846976, (68982249 : ℚ) / 1152921504606846976⟩, ⟨(-12389997 : ℚ) / 576460752303423488, (12389997 : ℚ) / 576460752303423488⟩]]

def state16 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q0.state16, box16⟩

end ABCFlow.N0ReturnTangent.Q0
