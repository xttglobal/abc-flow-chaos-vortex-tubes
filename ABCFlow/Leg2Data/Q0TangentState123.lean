/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0State123
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def box123 : Fin 2 → JetChecker.Box := ![![⟨(-3131857118869 : ℚ) / 1152921504606846976, (1565928559219 : ℚ) / 576460752303423488⟩, ⟨(-49408847565 : ℚ) / 72057594037927936, (790541561043 : ℚ) / 1152921504606846976⟩, ⟨(-255765672979 : ℚ) / 1152921504606846976, (255765672987 : ℚ) / 1152921504606846976⟩], ![⟨(-21990523675801 : ℚ) / 1152921504606846976, (21990523676067 : ℚ) / 1152921504606846976⟩, ⟨(-2721192897137 : ℚ) / 576460752303423488, (5442385794293 : ℚ) / 1152921504606846976⟩, ⟨(-1732910629791 : ℚ) / 1152921504606846976, (866455314905 : ℚ) / 576460752303423488⟩]]

def state123 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q0.state123, box123⟩

end ABCFlow.Leg2Tangent.Q0
