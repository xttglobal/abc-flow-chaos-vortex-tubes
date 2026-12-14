/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3State13
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def box13 : Fin 2 → JetChecker.Box := ![![⟨(-118505 : ℚ) / 576460752303423488, (14813 : ℚ) / 72057594037927936⟩, ⟨(-168507 : ℚ) / 1152921504606846976, (84255 : ℚ) / 576460752303423488⟩, ⟨(-777 : ℚ) / 9007199254740992, (99453 : ℚ) / 1152921504606846976⟩], ![⟨(-59815941 : ℚ) / 1152921504606846976, (59815939 : ℚ) / 1152921504606846976⟩, ⟨(-42661133 : ℚ) / 1152921504606846976, (42661131 : ℚ) / 1152921504606846976⟩, ⟨(-25247295 : ℚ) / 1152921504606846976, (25247299 : ℚ) / 1152921504606846976⟩]]

def state13 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q3.state13, box13⟩

end ABCFlow.Leg2Tangent.Q3
