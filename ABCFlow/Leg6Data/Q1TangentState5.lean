/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State5
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box5 : Fin 2 → JetChecker.Box := ![![⟨(-18505 : ℚ) / 576460752303423488, (37009 : ℚ) / 1152921504606846976⟩, ⟨(-9049 : ℚ) / 288230376151711744, (18097 : ℚ) / 576460752303423488⟩, ⟨(-24555 : ℚ) / 1152921504606846976, (24555 : ℚ) / 1152921504606846976⟩], ![⟨(-339595 : ℚ) / 1152921504606846976, (339591 : ℚ) / 1152921504606846976⟩, ⟨(-166435 : ℚ) / 576460752303423488, (332873 : ℚ) / 1152921504606846976⟩, ⟨(-228957 : ℚ) / 1152921504606846976, (7155 : ℚ) / 36028797018963968⟩]]

def state5 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state5, box5⟩

end ABCFlow.Leg6Tangent.Q1
