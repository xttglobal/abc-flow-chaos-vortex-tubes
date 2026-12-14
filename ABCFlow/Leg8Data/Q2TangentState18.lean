/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2State18
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def box18 : Fin 2 → JetChecker.Box := ![![⟨(-34429 : ℚ) / 72057594037927936, (34429 : ℚ) / 72057594037927936⟩, ⟨(-430817 : ℚ) / 1152921504606846976, (430813 : ℚ) / 1152921504606846976⟩, ⟨(-57535 : ℚ) / 576460752303423488, (57535 : ℚ) / 576460752303423488⟩], ![⟨(-120692529 : ℚ) / 1152921504606846976, (120692539 : ℚ) / 1152921504606846976⟩, ⟨(-47218805 : ℚ) / 576460752303423488, (47218801 : ℚ) / 576460752303423488⟩, ⟨(-24786435 : ℚ) / 1152921504606846976, (24786437 : ℚ) / 1152921504606846976⟩]]

def state18 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q2.state18, box18⟩

end ABCFlow.Leg8Tangent.Q2
