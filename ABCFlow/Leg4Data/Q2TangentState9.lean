/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2State9
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def box9 : Fin 2 → JetChecker.Box := ![![⟨(-77347 : ℚ) / 1152921504606846976, (77345 : ℚ) / 1152921504606846976⟩, ⟨(-71739 : ℚ) / 1152921504606846976, (8967 : ℚ) / 144115188075855872⟩, ⟨(-1645 : ℚ) / 36028797018963968, (52639 : ℚ) / 1152921504606846976⟩], ![⟨(-689985 : ℚ) / 36028797018963968, (22079523 : ℚ) / 1152921504606846976⟩, ⟨(-20576283 : ℚ) / 1152921504606846976, (20576283 : ℚ) / 1152921504606846976⟩, ⟨(-15134405 : ℚ) / 1152921504606846976, (7567203 : ℚ) / 576460752303423488⟩]]

def state9 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q2.state9, box9⟩

end ABCFlow.Leg4Tangent.Q2
