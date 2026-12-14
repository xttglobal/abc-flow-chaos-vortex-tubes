/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1State78
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def box78 : Fin 2 → JetChecker.Box := ![![⟨(-77074595835 : ℚ) / 1152921504606846976, (38537297947 : ℚ) / 576460752303423488⟩, ⟨(-42783095233 : ℚ) / 1152921504606846976, (42783095237 : ℚ) / 1152921504606846976⟩, ⟨(-61429385493 : ℚ) / 1152921504606846976, (30714692747 : ℚ) / 576460752303423488⟩], ![⟨(-598390916107 : ℚ) / 1152921504606846976, (149597729127 : ℚ) / 288230376151711744⟩, ⟨(-19405336489 : ℚ) / 72057594037927936, (310485383819 : ℚ) / 1152921504606846976⟩, ⟨(-222066129369 : ℚ) / 576460752303423488, (222066129377 : ℚ) / 576460752303423488⟩]]

def state78 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q1.state78, box78⟩

end ABCFlow.Leg8Tangent.Q1
