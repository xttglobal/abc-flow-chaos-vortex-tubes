/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3State16
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def box16 : Fin 2 → JetChecker.Box := ![![⟨(-217025 : ℚ) / 576460752303423488, (434045 : ℚ) / 1152921504606846976⟩, ⟨(-156055 : ℚ) / 576460752303423488, (156057 : ℚ) / 576460752303423488⟩, ⟨(-112505 : ℚ) / 1152921504606846976, (112505 : ℚ) / 1152921504606846976⟩], ![⟨(-47806947 : ℚ) / 576460752303423488, (95613891 : ℚ) / 1152921504606846976⟩, ⟨(-68848647 : ℚ) / 1152921504606846976, (8606081 : ℚ) / 144115188075855872⟩, ⟨(-24743877 : ℚ) / 1152921504606846976, (12371937 : ℚ) / 576460752303423488⟩]]

def state16 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q3.state16, box16⟩

end ABCFlow.Leg8Tangent.Q3
