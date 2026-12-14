/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3State61
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def box61 : Fin 2 → JetChecker.Box := ![![⟨(-7374950735 : ℚ) / 1152921504606846976, (7374950121 : ℚ) / 1152921504606846976⟩, ⟨(-1927501891 : ℚ) / 576460752303423488, (3855003781 : ℚ) / 1152921504606846976⟩, ⟨(-1988460591 : ℚ) / 576460752303423488, (3976921181 : ℚ) / 1152921504606846976⟩], ![⟨(-214464207065 : ℚ) / 1152921504606846976, (214464209245 : ℚ) / 1152921504606846976⟩, ⟨(-9001288125 : ℚ) / 288230376151711744, (18002576253 : ℚ) / 576460752303423488⟩, ⟨(-18254155643 : ℚ) / 576460752303423488, (36508311287 : ℚ) / 1152921504606846976⟩]]

def state61 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q3.state61, box61⟩

end ABCFlow.Leg7Tangent.Q3
