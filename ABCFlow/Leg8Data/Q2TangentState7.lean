/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2State7
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def box7 : Fin 2 → JetChecker.Box := ![![⟨(-479 : ℚ) / 9007199254740992, (479 : ℚ) / 9007199254740992⟩, ⟨(-57615 : ℚ) / 1152921504606846976, (28807 : ℚ) / 576460752303423488⟩, ⟨(-25275 : ℚ) / 576460752303423488, (50549 : ℚ) / 1152921504606846976⟩], ![⟨(-13270337 : ℚ) / 1152921504606846976, (13270339 : ℚ) / 1152921504606846976⟩, ⟨(-3134909 : ℚ) / 288230376151711744, (12539633 : ℚ) / 1152921504606846976⟩, ⟨(-11019053 : ℚ) / 1152921504606846976, (11019055 : ℚ) / 1152921504606846976⟩]]

def state7 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q2.state7, box7⟩

end ABCFlow.Leg8Tangent.Q2
