/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State94
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box94 : Fin 2 → JetChecker.Box := ![![⟨(-1216780815 : ℚ) / 144115188075855872, (4867123237 : ℚ) / 576460752303423488⟩, ⟨(-6150187039 : ℚ) / 576460752303423488, (192193347 : ℚ) / 18014398509481984⟩, ⟨(-88228981 : ℚ) / 288230376151711744, (352915919 : ℚ) / 1152921504606846976⟩], ![⟨(-43724842663 : ℚ) / 288230376151711744, (5465605331 : ℚ) / 36028797018963968⟩, ⟨(-196646102107 : ℚ) / 1152921504606846976, (196646102105 : ℚ) / 1152921504606846976⟩, ⟨(-5658246823 : ℚ) / 1152921504606846976, (5658246821 : ℚ) / 1152921504606846976⟩]]

def state94 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state94, box94⟩

end ABCFlow.Leg6Tangent.Q0
