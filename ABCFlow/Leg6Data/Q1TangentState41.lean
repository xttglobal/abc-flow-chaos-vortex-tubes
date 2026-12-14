/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State41
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box41 : Fin 2 → JetChecker.Box := ![![⟨(-125136379 : ℚ) / 1152921504606846976, (125136375 : ℚ) / 1152921504606846976⟩, ⟨(-36088347 : ℚ) / 576460752303423488, (72176683 : ℚ) / 1152921504606846976⟩, ⟨(-32246249 : ℚ) / 576460752303423488, (64492499 : ℚ) / 1152921504606846976⟩], ![⟨(-3631166825 : ℚ) / 1152921504606846976, (3631166805 : ℚ) / 1152921504606846976⟩, ⟨(-1073806699 : ℚ) / 576460752303423488, (2147613437 : ℚ) / 1152921504606846976⟩, ⟨(-1997968537 : ℚ) / 1152921504606846976, (1997968539 : ℚ) / 1152921504606846976⟩]]

def state41 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state41, box41⟩

end ABCFlow.Leg6Tangent.Q1
