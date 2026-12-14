/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State24
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box24 : Fin 2 → JetChecker.Box := ![![⟨(-4186303 : ℚ) / 576460752303423488, (8372603 : ℚ) / 1152921504606846976⟩, ⟨(-5679683 : ℚ) / 1152921504606846976, (5679683 : ℚ) / 1152921504606846976⟩, ⟨(-673703 : ℚ) / 288230376151711744, (2694811 : ℚ) / 1152921504606846976⟩], ![⟨(-7443557 : ℚ) / 72057594037927936, (119096893 : ℚ) / 1152921504606846976⟩, ⟨(-82036485 : ℚ) / 1152921504606846976, (82036471 : ℚ) / 1152921504606846976⟩, ⟨(-45409009 : ℚ) / 1152921504606846976, (45409007 : ℚ) / 1152921504606846976⟩]]

def state24 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state24, box24⟩

end ABCFlow.Leg6Tangent.Q0
