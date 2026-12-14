/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State180
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box180 : Fin 2 → JetChecker.Box := ![![⟨(-109517476783 : ℚ) / 18014398509481984, (7009118516361 : ℚ) / 1152921504606846976⟩, ⟨(-1311845528819 : ℚ) / 576460752303423488, (2623691057665 : ℚ) / 1152921504606846976⟩, ⟨(-2278175975493 : ℚ) / 1152921504606846976, (2278175975529 : ℚ) / 1152921504606846976⟩], ![⟨(-39609308693723 : ℚ) / 1152921504606846976, (39609308693333 : ℚ) / 1152921504606846976⟩, ⟨(-3279934288763 : ℚ) / 288230376151711744, (6559868577525 : ℚ) / 576460752303423488⟩, ⟨(-11175005492039 : ℚ) / 1152921504606846976, (11175005492035 : ℚ) / 1152921504606846976⟩]]

def state180 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state180, box180⟩

end ABCFlow.Leg6Tangent.Q0
