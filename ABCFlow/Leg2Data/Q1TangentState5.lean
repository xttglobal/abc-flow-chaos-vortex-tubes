/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1State5
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def box5 : Fin 2 → JetChecker.Box := ![![⟨(-19673 : ℚ) / 576460752303423488, (39345 : ℚ) / 1152921504606846976⟩, ⟨(-15305 : ℚ) / 576460752303423488, (30609 : ℚ) / 1152921504606846976⟩, ⟨(-16117 : ℚ) / 576460752303423488, (16117 : ℚ) / 576460752303423488⟩], ![⟨(-4804901 : ℚ) / 576460752303423488, (9609799 : ℚ) / 1152921504606846976⟩, ⟨(-7516545 : ℚ) / 1152921504606846976, (58723 : ℚ) / 9007199254740992⟩, ⟨(-1980903 : ℚ) / 288230376151711744, (1980903 : ℚ) / 288230376151711744⟩]]

def state5 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q1.state5, box5⟩

end ABCFlow.Leg2Tangent.Q1
