/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2State16
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def box16 : Fin 2 → JetChecker.Box := ![![⟨(-27127 : ℚ) / 72057594037927936, (217017 : ℚ) / 576460752303423488⟩, ⟨(-156071 : ℚ) / 576460752303423488, (78035 : ℚ) / 288230376151711744⟩, ⟨(-112513 : ℚ) / 1152921504606846976, (56257 : ℚ) / 576460752303423488⟩], ![⟨(-23903539 : ℚ) / 288230376151711744, (47807083 : ℚ) / 576460752303423488⟩, ⟨(-68857729 : ℚ) / 1152921504606846976, (34428861 : ℚ) / 576460752303423488⟩, ⟨(-773323 : ℚ) / 36028797018963968, (12373169 : ℚ) / 576460752303423488⟩]]

def state16 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q2.state16, box16⟩

end ABCFlow.Leg8Tangent.Q2
