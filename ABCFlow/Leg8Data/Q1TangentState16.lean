/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1State16
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def box16 : Fin 2 → JetChecker.Box := ![![⟨(-434031 : ℚ) / 1152921504606846976, (27127 : ℚ) / 72057594037927936⟩, ⟨(-19511 : ℚ) / 72057594037927936, (19511 : ℚ) / 72057594037927936⟩, ⟨(-112521 : ℚ) / 1152921504606846976, (112525 : ℚ) / 1152921504606846976⟩], ![⟨(-23903607 : ℚ) / 288230376151711744, (47807213 : ℚ) / 576460752303423488⟩, ⟨(-68866807 : ℚ) / 1152921504606846976, (8608351 : ℚ) / 144115188075855872⟩, ⟨(-12374401 : ℚ) / 576460752303423488, (12374401 : ℚ) / 576460752303423488⟩]]

def state16 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q1.state16, box16⟩

end ABCFlow.Leg8Tangent.Q1
