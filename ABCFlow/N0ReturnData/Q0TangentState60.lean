/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0State60
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def box60 : Fin 2 → JetChecker.Box := ![![⟨(-2658009889 : ℚ) / 576460752303423488, (664502459 : ℚ) / 144115188075855872⟩, ⟨(-344751337 : ℚ) / 144115188075855872, (2758010697 : ℚ) / 1152921504606846976⟩, ⟨(-180976565 : ℚ) / 72057594037927936, (180976565 : ℚ) / 72057594037927936⟩], ![⟨(-20563619253 : ℚ) / 144115188075855872, (164508954541 : ℚ) / 1152921504606846976⟩, ⟨(-25869503339 : ℚ) / 1152921504606846976, (25869503343 : ℚ) / 1152921504606846976⟩, ⟨(-26659713841 : ℚ) / 1152921504606846976, (26659713841 : ℚ) / 1152921504606846976⟩]]

def state60 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q0.state60, box60⟩

end ABCFlow.N0ReturnTangent.Q0
