/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0State8
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def box8 : Fin 2 → JetChecker.Box := ![![⟨(-57429 : ℚ) / 1152921504606846976, (57431 : ℚ) / 1152921504606846976⟩, ⟨(-57261 : ℚ) / 1152921504606846976, (57259 : ℚ) / 1152921504606846976⟩, ⟨(-20631 : ℚ) / 576460752303423488, (41261 : ℚ) / 1152921504606846976⟩], ![⟨(-16321785 : ℚ) / 1152921504606846976, (8160893 : ℚ) / 576460752303423488⟩, ⟨(-16359823 : ℚ) / 1152921504606846976, (16359823 : ℚ) / 1152921504606846976⟩, ⟨(-11811689 : ℚ) / 1152921504606846976, (11811689 : ℚ) / 1152921504606846976⟩]]

def state8 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q0.state8, box8⟩

end ABCFlow.Leg4Tangent.Q0
