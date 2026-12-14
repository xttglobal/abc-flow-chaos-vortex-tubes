/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2State93
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def box93 : Fin 2 → JetChecker.Box := ![![⟨(-334667473209 : ℚ) / 576460752303423488, (669334944027 : ℚ) / 1152921504606846976⟩, ⟨(-91298646837 : ℚ) / 1152921504606846976, (45649323421 : ℚ) / 576460752303423488⟩, ⟨(-57704498107 : ℚ) / 1152921504606846976, (57704498103 : ℚ) / 1152921504606846976⟩], ![⟨(-5031785012031 : ℚ) / 1152921504606846976, (2515892505581 : ℚ) / 576460752303423488⟩, ⟨(-327099957079 : ℚ) / 576460752303423488, (654199914169 : ℚ) / 1152921504606846976⟩, ⟨(-410284800649 : ℚ) / 1152921504606846976, (410284800641 : ℚ) / 1152921504606846976⟩]]

def state93 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q2.state93, box93⟩

end ABCFlow.Leg8Tangent.Q2
