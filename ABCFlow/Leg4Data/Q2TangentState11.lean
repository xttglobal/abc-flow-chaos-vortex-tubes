/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2State11
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def box11 : Fin 2 → JetChecker.Box := ![![⟨(-132097 : ℚ) / 1152921504606846976, (132097 : ℚ) / 1152921504606846976⟩, ⟨(-104409 : ℚ) / 1152921504606846976, (104407 : ℚ) / 1152921504606846976⟩, ⟨(-18821 : ℚ) / 288230376151711744, (75283 : ℚ) / 1152921504606846976⟩], ![⟨(-37938951 : ℚ) / 1152921504606846976, (18969477 : ℚ) / 576460752303423488⟩, ⟨(-7525821 : ℚ) / 288230376151711744, (30103285 : ℚ) / 1152921504606846976⟩, ⟨(-5442781 : ℚ) / 288230376151711744, (5442781 : ℚ) / 288230376151711744⟩]]

def state11 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q2.state11, box11⟩

end ABCFlow.Leg4Tangent.Q2
