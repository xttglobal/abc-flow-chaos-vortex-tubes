/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3State120
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def box120 : Fin 2 → JetChecker.Box := ![![⟨(-1329143137929 : ℚ) / 576460752303423488, (2658286276159 : ℚ) / 1152921504606846976⟩, ⟨(-603606153921 : ℚ) / 576460752303423488, (1207212307799 : ℚ) / 1152921504606846976⟩, ⟨(-213853050719 : ℚ) / 576460752303423488, (427706101409 : ℚ) / 1152921504606846976⟩], ![⟨(-8096232637135 : ℚ) / 576460752303423488, (1012029079661 : ℚ) / 72057594037927936⟩, ⟨(-3601435558657 : ℚ) / 576460752303423488, (3601435558677 : ℚ) / 576460752303423488⟩, ⟨(-1255737629503 : ℚ) / 576460752303423488, (1255737629513 : ℚ) / 576460752303423488⟩]]

def state120 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q3.state120, box120⟩

end ABCFlow.Leg8Tangent.Q3
