/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State45
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box45 : Fin 2 → JetChecker.Box := ![![⟨(-52440973 : ℚ) / 288230376151711744, (104881937 : ℚ) / 576460752303423488⟩, ⟨(-56450351 : ℚ) / 1152921504606846976, (56450365 : ℚ) / 1152921504606846976⟩, ⟨(-110834537 : ℚ) / 1152921504606846976, (110834527 : ℚ) / 1152921504606846976⟩], ![⟨(-6244711467 : ℚ) / 1152921504606846976, (6244711471 : ℚ) / 1152921504606846976⟩, ⟨(-1695963345 : ℚ) / 1152921504606846976, (1695963347 : ℚ) / 1152921504606846976⟩, ⟨(-3440490671 : ℚ) / 1152921504606846976, (3440490675 : ℚ) / 1152921504606846976⟩]]

def state45 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state45, box45⟩

end ABCFlow.Leg6Tangent.Q3
