/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3State75
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def box75 : Fin 2 → JetChecker.Box := ![![⟨(-44735764693 : ℚ) / 1152921504606846976, (44735764851 : ℚ) / 1152921504606846976⟩, ⟨(-42880962201 : ℚ) / 1152921504606846976, (42880962211 : ℚ) / 1152921504606846976⟩, ⟨(-20564047817 : ℚ) / 576460752303423488, (20564047815 : ℚ) / 576460752303423488⟩], ![⟨(-367237368567 : ℚ) / 1152921504606846976, (367237368813 : ℚ) / 1152921504606846976⟩, ⟨(-156389682125 : ℚ) / 576460752303423488, (156389682129 : ℚ) / 576460752303423488⟩, ⟨(-149163606307 : ℚ) / 576460752303423488, (149163606311 : ℚ) / 576460752303423488⟩]]

def state75 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q3.state75, box75⟩

end ABCFlow.Leg8Tangent.Q3
