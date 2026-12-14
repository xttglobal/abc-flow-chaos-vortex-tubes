/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3State53
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def box53 : Fin 2 → JetChecker.Box := ![![⟨(-961121979 : ℚ) / 1152921504606846976, (961121749 : ℚ) / 1152921504606846976⟩, ⟨(-258903207 : ℚ) / 1152921504606846976, (258903201 : ℚ) / 1152921504606846976⟩, ⟨(-226710995 : ℚ) / 1152921504606846976, (226710997 : ℚ) / 1152921504606846976⟩], ![⟨(-31750811067 : ℚ) / 576460752303423488, (31750811475 : ℚ) / 576460752303423488⟩, ⟨(-4132510843 : ℚ) / 1152921504606846976, (2066255425 : ℚ) / 576460752303423488⟩, ⟨(-2939841141 : ℚ) / 1152921504606846976, (1469920569 : ℚ) / 576460752303423488⟩]]

def state53 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q3.state53, box53⟩

end ABCFlow.Leg7Tangent.Q3
