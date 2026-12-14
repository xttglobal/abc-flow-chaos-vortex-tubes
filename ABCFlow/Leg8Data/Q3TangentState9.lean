/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3State9
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def box9 : Fin 2 → JetChecker.Box := ![![⟨(-50785 : ℚ) / 576460752303423488, (101569 : ℚ) / 1152921504606846976⟩, ⟨(-94233 : ℚ) / 1152921504606846976, (47119 : ℚ) / 576460752303423488⟩, ⟨(-69193 : ℚ) / 1152921504606846976, (69191 : ℚ) / 1152921504606846976⟩], ![⟨(-22197385 : ℚ) / 1152921504606846976, (22197387 : ℚ) / 1152921504606846976⟩, ⟨(-646635 : ℚ) / 36028797018963968, (10346161 : ℚ) / 576460752303423488⟩, ⟨(-7614979 : ℚ) / 576460752303423488, (15229955 : ℚ) / 1152921504606846976⟩]]

def state9 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q3.state9, box9⟩

end ABCFlow.Leg8Tangent.Q3
