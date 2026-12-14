/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State81
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box81 : Fin 2 → JetChecker.Box := ![![⟨(-3982708277 : ℚ) / 1152921504606846976, (7778727 : ℚ) / 2251799813685248⟩, ⟨(-2299069023 : ℚ) / 1152921504606846976, (2299069045 : ℚ) / 1152921504606846976⟩, ⟨(-371484661 : ℚ) / 288230376151711744, (1485938623 : ℚ) / 1152921504606846976⟩], ![⟨(-19621601631 : ℚ) / 288230376151711744, (78486406475 : ℚ) / 1152921504606846976⟩, ⟨(-18334547897 : ℚ) / 576460752303423488, (36669095789 : ℚ) / 1152921504606846976⟩, ⟨(-5929575381 : ℚ) / 288230376151711744, (23718301523 : ℚ) / 1152921504606846976⟩]]

def state81 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state81, box81⟩

end ABCFlow.Leg6Tangent.Q0
