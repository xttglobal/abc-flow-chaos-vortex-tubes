/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1State85
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def box85 : Fin 2 → JetChecker.Box := ![![⟨(-260383084471 : ℚ) / 1152921504606846976, (260383081611 : ℚ) / 1152921504606846976⟩, ⟨(-24875059993 : ℚ) / 288230376151711744, (49750119985 : ℚ) / 576460752303423488⟩, ⟨(-88600060789 : ℚ) / 1152921504606846976, (88600060779 : ℚ) / 1152921504606846976⟩], ![⟨(-1038068950287 : ℚ) / 576460752303423488, (129758618805 : ℚ) / 72057594037927936⟩, ⟨(-379551251351 : ℚ) / 576460752303423488, (379551251349 : ℚ) / 576460752303423488⟩, ⟨(-168799546685 : ℚ) / 288230376151711744, (675198186749 : ℚ) / 1152921504606846976⟩]]

def state85 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q1.state85, box85⟩

end ABCFlow.Leg7Tangent.Q1
