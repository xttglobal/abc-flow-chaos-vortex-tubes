/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3State37
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def box37 : Fin 2 → JetChecker.Box := ![![⟨(-10632365 : ℚ) / 576460752303423488, (21264761 : ℚ) / 1152921504606846976⟩, ⟨(-7500489 : ℚ) / 1152921504606846976, (7500497 : ℚ) / 1152921504606846976⟩, ⟨(-807555 : ℚ) / 288230376151711744, (807555 : ℚ) / 288230376151711744⟩], ![⟨(-3793138973 : ℚ) / 1152921504606846976, (1896569451 : ℚ) / 576460752303423488⟩, ⟨(-1032501523 : ℚ) / 1152921504606846976, (1032501495 : ℚ) / 1152921504606846976⟩, ⟨(-137448753 : ℚ) / 576460752303423488, (274897505 : ℚ) / 1152921504606846976⟩]]

def state37 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q3.state37, box37⟩

end ABCFlow.Leg3Tangent.Q3
