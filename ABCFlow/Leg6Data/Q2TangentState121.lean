/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State121
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box121 : Fin 2 → JetChecker.Box := ![![⟨(-749511213423 : ℚ) / 1152921504606846976, (11711112823 : ℚ) / 18014398509481984⟩, ⟨(-14513734747 : ℚ) / 576460752303423488, (29027469683 : ℚ) / 1152921504606846976⟩, ⟨(-3637711369 : ℚ) / 288230376151711744, (7275422739 : ℚ) / 576460752303423488⟩], ![⟨(-1498990891539 : ℚ) / 144115188075855872, (11991927136635 : ℚ) / 1152921504606846976⟩, ⟨(-332541124331 : ℚ) / 1152921504606846976, (166270562217 : ℚ) / 576460752303423488⟩, ⟨(-24097629215 : ℚ) / 288230376151711744, (96390516861 : ℚ) / 1152921504606846976⟩]]

def state121 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state121, box121⟩

end ABCFlow.Leg6Tangent.Q2
