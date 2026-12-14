/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2State7
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def box7 : Fin 2 → JetChecker.Box := ![![⟨(-14441 : ℚ) / 288230376151711744, (28883 : ℚ) / 576460752303423488⟩, ⟨(-55057 : ℚ) / 1152921504606846976, (55057 : ℚ) / 1152921504606846976⟩, ⟨(-47909 : ℚ) / 1152921504606846976, (47909 : ℚ) / 1152921504606846976⟩], ![⟨(-6488097 : ℚ) / 576460752303423488, (3244049 : ℚ) / 288230376151711744⟩, ⟨(-12426017 : ℚ) / 1152921504606846976, (12426019 : ℚ) / 1152921504606846976⟩, ⟨(-2707141 : ℚ) / 288230376151711744, (10828567 : ℚ) / 1152921504606846976⟩]]

def state7 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q2.state7, box7⟩

end ABCFlow.Leg7Tangent.Q2
