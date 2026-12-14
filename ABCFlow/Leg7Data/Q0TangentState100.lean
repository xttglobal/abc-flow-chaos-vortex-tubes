/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0State100
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def box100 : Fin 2 → JetChecker.Box := ![![⟨(-1017792447109 : ℚ) / 1152921504606846976, (127224055201 : ℚ) / 144115188075855872⟩, ⟨(-146577325617 : ℚ) / 1152921504606846976, (9161082851 : ℚ) / 72057594037927936⟩, ⟨(-98179934173 : ℚ) / 1152921504606846976, (12272491771 : ℚ) / 144115188075855872⟩], ![⟨(-7945546618269 : ℚ) / 1152921504606846976, (496596663663 : ℚ) / 72057594037927936⟩, ⟨(-513006382807 : ℚ) / 576460752303423488, (1026012765601 : ℚ) / 1152921504606846976⟩, ⟨(-658342814901 : ℚ) / 1152921504606846976, (329171407455 : ℚ) / 576460752303423488⟩]]

def state100 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q0.state100, box100⟩

end ABCFlow.Leg7Tangent.Q0
