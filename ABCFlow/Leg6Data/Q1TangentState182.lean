/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State182
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box182 : Fin 2 → JetChecker.Box := ![![⟨(-10011957208395 : ℚ) / 1152921504606846976, (5005978605389 : ℚ) / 576460752303423488⟩, ⟨(-2906012351011 : ℚ) / 1152921504606846976, (1453006175515 : ℚ) / 576460752303423488⟩, ⟨(-1989546008897 : ℚ) / 1152921504606846976, (1989546008923 : ℚ) / 1152921504606846976⟩], ![⟨(-13839837044809 : ℚ) / 288230376151711744, (55359348176825 : ℚ) / 1152921504606846976⟩, ⟨(-14521232515119 : ℚ) / 1152921504606846976, (14521232515119 : ℚ) / 1152921504606846976⟩, ⟨(-9770430581347 : ℚ) / 1152921504606846976, (9770430581321 : ℚ) / 1152921504606846976⟩]]

def state182 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state182, box182⟩

end ABCFlow.Leg6Tangent.Q1
