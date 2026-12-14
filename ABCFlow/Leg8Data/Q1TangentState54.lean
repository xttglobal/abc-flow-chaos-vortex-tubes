/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1State54
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def box54 : Fin 2 → JetChecker.Box := ![![⟨(-638964737 : ℚ) / 576460752303423488, (1277929565 : ℚ) / 1152921504606846976⟩, ⟨(-205976021 : ℚ) / 576460752303423488, (205976019 : ℚ) / 576460752303423488⟩, ⟨(-347513219 : ℚ) / 1152921504606846976, (347513219 : ℚ) / 1152921504606846976⟩], ![⟨(-71064536303 : ℚ) / 1152921504606846976, (35532268459 : ℚ) / 576460752303423488⟩, ⟨(-5052419249 : ℚ) / 1152921504606846976, (5052419253 : ℚ) / 1152921504606846976⟩, ⟨(-3746100885 : ℚ) / 1152921504606846976, (3746100889 : ℚ) / 1152921504606846976⟩]]

def state54 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q1.state54, box54⟩

end ABCFlow.Leg8Tangent.Q1
