/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State9
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box9 : Fin 2 → JetChecker.Box := ![![⟨(-101527 : ℚ) / 1152921504606846976, (101529 : ℚ) / 1152921504606846976⟩, ⟨(-31259 : ℚ) / 288230376151711744, (31259 : ℚ) / 288230376151711744⟩, ⟨(-3231 : ℚ) / 72057594037927936, (51695 : ℚ) / 1152921504606846976⟩], ![⟨(-962543 : ℚ) / 1152921504606846976, (962543 : ℚ) / 1152921504606846976⟩, ⟨(-592571 : ℚ) / 576460752303423488, (1185139 : ℚ) / 1152921504606846976⟩, ⟨(-249117 : ℚ) / 576460752303423488, (62279 : ℚ) / 144115188075855872⟩]]

def state9 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state9, box9⟩

end ABCFlow.Leg6Tangent.Q0
