/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3State28
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def box28 : Fin 2 → JetChecker.Box := ![![⟨(-2526871 : ℚ) / 1152921504606846976, (2526859 : ℚ) / 1152921504606846976⟩, ⟨(-463657 : ℚ) / 288230376151711744, (1854593 : ℚ) / 1152921504606846976⟩, ⟨(-406527 : ℚ) / 1152921504606846976, (397 : ℚ) / 1125899906842624⟩], ![⟨(-653192335 : ℚ) / 1152921504606846976, (20412261 : ℚ) / 36028797018963968⟩, ⟨(-467453423 : ℚ) / 1152921504606846976, (58431679 : ℚ) / 144115188075855872⟩, ⟨(-83020817 : ℚ) / 1152921504606846976, (41510409 : ℚ) / 576460752303423488⟩]]

def state28 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q3.state28, box28⟩

end ABCFlow.Leg4Tangent.Q3
