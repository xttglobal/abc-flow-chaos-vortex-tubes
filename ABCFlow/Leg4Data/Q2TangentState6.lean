/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2State6
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def box6 : Fin 2 → JetChecker.Box := ![![⟨(-10061 : ℚ) / 288230376151711744, (40243 : ℚ) / 1152921504606846976⟩, ⟨(-31593 : ℚ) / 1152921504606846976, (15795 : ℚ) / 576460752303423488⟩, ⟨(-34029 : ℚ) / 1152921504606846976, (34029 : ℚ) / 1152921504606846976⟩], ![⟨(-11305419 : ℚ) / 1152921504606846976, (11305421 : ℚ) / 1152921504606846976⟩, ⟨(-557795 : ℚ) / 72057594037927936, (557795 : ℚ) / 72057594037927936⟩, ⟨(-4812883 : ℚ) / 576460752303423488, (4812883 : ℚ) / 576460752303423488⟩]]

def state6 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q2.state6, box6⟩

end ABCFlow.Leg4Tangent.Q2
