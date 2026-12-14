/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2State121
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def box121 : Fin 2 → JetChecker.Box := ![![⟨(-1076553430293 : ℚ) / 576460752303423488, (2153106860665 : ℚ) / 1152921504606846976⟩, ⟨(-265159513171 : ℚ) / 288230376151711744, (530319026341 : ℚ) / 576460752303423488⟩, ⟨(-384346133237 : ℚ) / 1152921504606846976, (384346133241 : ℚ) / 1152921504606846976⟩], ![⟨(-3686828814677 : ℚ) / 288230376151711744, (7373657629451 : ℚ) / 576460752303423488⟩, ⟨(-1771810449225 : ℚ) / 288230376151711744, (7087241796883 : ℚ) / 1152921504606846976⟩, ⟨(-1262189190909 : ℚ) / 576460752303423488, (2524378381799 : ℚ) / 1152921504606846976⟩]]

def state121 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q2.state121, box121⟩

end ABCFlow.Leg4Tangent.Q2
