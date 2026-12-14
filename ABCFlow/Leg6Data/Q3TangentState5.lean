/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State5
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box5 : Fin 2 → JetChecker.Box := ![![⟨(-18505 : ℚ) / 576460752303423488, (37009 : ℚ) / 1152921504606846976⟩, ⟨(-9049 : ℚ) / 288230376151711744, (36197 : ℚ) / 1152921504606846976⟩, ⟨(-24555 : ℚ) / 1152921504606846976, (12277 : ℚ) / 576460752303423488⟩], ![⟨(-169791 : ℚ) / 576460752303423488, (2653 : ℚ) / 9007199254740992⟩, ⟨(-166435 : ℚ) / 576460752303423488, (166435 : ℚ) / 576460752303423488⟩, ⟨(-114479 : ℚ) / 576460752303423488, (228957 : ℚ) / 1152921504606846976⟩]]

def state5 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state5, box5⟩

end ABCFlow.Leg6Tangent.Q3
