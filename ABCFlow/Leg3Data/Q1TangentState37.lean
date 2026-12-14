/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1State37
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def box37 : Fin 2 → JetChecker.Box := ![![⟨(-166087 : ℚ) / 9007199254740992, (10629595 : ℚ) / 576460752303423488⟩, ⟨(-7485313 : ℚ) / 1152921504606846976, (3742655 : ℚ) / 576460752303423488⟩, ⟨(-806663 : ℚ) / 288230376151711744, (3226653 : ℚ) / 1152921504606846976⟩], ![⟨(-1895699593 : ℚ) / 576460752303423488, (3791399237 : ℚ) / 1152921504606846976⟩, ⟨(-1029551879 : ℚ) / 1152921504606846976, (1029551887 : ℚ) / 1152921504606846976⟩, ⟨(-137092897 : ℚ) / 576460752303423488, (274185793 : ℚ) / 1152921504606846976⟩]]

def state37 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q1.state37, box37⟩

end ABCFlow.Leg3Tangent.Q1
