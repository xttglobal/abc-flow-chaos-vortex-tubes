/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2State124
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def box124 : Fin 2 → JetChecker.Box := ![![⟨(-1809702097479 : ℚ) / 576460752303423488, (3619404196375 : ℚ) / 1152921504606846976⟩, ⟨(-47403070679 : ℚ) / 72057594037927936, (379224565439 : ℚ) / 576460752303423488⟩, ⟨(-118522102949 : ℚ) / 576460752303423488, (237044205909 : ℚ) / 1152921504606846976⟩], ![⟨(-12742224875487 : ℚ) / 576460752303423488, (25484449750829 : ℚ) / 1152921504606846976⟩, ⟨(-5236682451089 : ℚ) / 1152921504606846976, (5236682451105 : ℚ) / 1152921504606846976⟩, ⟨(-1610900319319 : ℚ) / 1152921504606846976, (805450159661 : ℚ) / 576460752303423488⟩]]

def state124 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q2.state124, box124⟩

end ABCFlow.Leg2Tangent.Q2
