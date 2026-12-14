/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3State87
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def box87 : Fin 2 → JetChecker.Box := ![![⟨(-351978991623 : ℚ) / 1152921504606846976, (175989495587 : ℚ) / 576460752303423488⟩, ⟨(-110198130183 : ℚ) / 1152921504606846976, (110198130189 : ℚ) / 1152921504606846976⟩, ⟨(-39262117111 : ℚ) / 576460752303423488, (78524234219 : ℚ) / 1152921504606846976⟩], ![⟨(-2805771432683 : ℚ) / 1152921504606846976, (2805771434299 : ℚ) / 1152921504606846976⟩, ⟨(-842680553005 : ℚ) / 1152921504606846976, (842680552989 : ℚ) / 1152921504606846976⟩, ⟨(-599903629011 : ℚ) / 1152921504606846976, (149975907257 : ℚ) / 288230376151711744⟩]]

def state87 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q3.state87, box87⟩

end ABCFlow.Leg7Tangent.Q3
