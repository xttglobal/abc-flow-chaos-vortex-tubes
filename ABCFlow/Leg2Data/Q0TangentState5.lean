/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0State5
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def box5 : Fin 2 → JetChecker.Box := ![![⟨(-39349 : ℚ) / 1152921504606846976, (39351 : ℚ) / 1152921504606846976⟩, ⟨(-1913 : ℚ) / 72057594037927936, (15303 : ℚ) / 576460752303423488⟩, ⟨(-32235 : ℚ) / 1152921504606846976, (16117 : ℚ) / 576460752303423488⟩], ![⟨(-9610673 : ℚ) / 1152921504606846976, (9610673 : ℚ) / 1152921504606846976⟩, ⟨(-1879147 : ℚ) / 288230376151711744, (7516589 : ℚ) / 1152921504606846976⟩, ⟨(-3961881 : ℚ) / 576460752303423488, (3961881 : ℚ) / 576460752303423488⟩]]

def state5 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q0.state5, box5⟩

end ABCFlow.Leg2Tangent.Q0
