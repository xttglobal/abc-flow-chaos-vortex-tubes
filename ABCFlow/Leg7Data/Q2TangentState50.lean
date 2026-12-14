/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2State50
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def box50 : Fin 2 → JetChecker.Box := ![![⟨(-58444669 : ℚ) / 144115188075855872, (29222381 : ℚ) / 72057594037927936⟩, ⟨(-52147843 : ℚ) / 576460752303423488, (104295707 : ℚ) / 1152921504606846976⟩, ⟨(-5604747 : ℚ) / 72057594037927936, (89675951 : ℚ) / 1152921504606846976⟩], ![⟨(-38038392217 : ℚ) / 1152921504606846976, (38038392987 : ℚ) / 1152921504606846976⟩, ⟨(-2542538341 : ℚ) / 1152921504606846976, (2542538357 : ℚ) / 1152921504606846976⟩, ⟨(-1533442733 : ℚ) / 1152921504606846976, (1533442733 : ℚ) / 1152921504606846976⟩]]

def state50 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q2.state50, box50⟩

end ABCFlow.Leg7Tangent.Q2
