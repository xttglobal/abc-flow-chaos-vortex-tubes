/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State99
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box99 : Fin 2 → JetChecker.Box := ![![⟨(-22663975941 : ℚ) / 1152921504606846976, (22663976065 : ℚ) / 1152921504606846976⟩, ⟨(-5816737969 : ℚ) / 288230376151711744, (23266952167 : ℚ) / 1152921504606846976⟩, ⟨(-65751177 : ℚ) / 288230376151711744, (263004703 : ℚ) / 1152921504606846976⟩], ![⟨(-48034657795 : ℚ) / 144115188075855872, (384277262463 : ℚ) / 1152921504606846976⟩, ⟨(-46474720385 : ℚ) / 144115188075855872, (371797763237 : ℚ) / 1152921504606846976⟩, ⟨(-4074381249 : ℚ) / 1152921504606846976, (4074381247 : ℚ) / 1152921504606846976⟩]]

def state99 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state99, box99⟩

end ABCFlow.Leg6Tangent.Q2
