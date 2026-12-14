/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State20
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box20 : Fin 2 → JetChecker.Box := ![![⟨(-1032445 : ℚ) / 576460752303423488, (1032443 : ℚ) / 576460752303423488⟩, ⟨(-2178821 : ℚ) / 1152921504606846976, (2178815 : ℚ) / 1152921504606846976⟩, ⟨(-85339 : ℚ) / 144115188075855872, (85339 : ℚ) / 144115188075855872⟩], ![⟨(-24564547 : ℚ) / 1152921504606846976, (24564543 : ℚ) / 1152921504606846976⟩, ⟨(-6407699 : ℚ) / 288230376151711744, (25630821 : ℚ) / 1152921504606846976⟩, ⟨(-4542713 : ℚ) / 576460752303423488, (9085425 : ℚ) / 1152921504606846976⟩]]

def state20 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state20, box20⟩

end ABCFlow.Leg6Tangent.Q1
