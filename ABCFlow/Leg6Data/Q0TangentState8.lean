/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State8
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box8 : Fin 2 → JetChecker.Box := ![![⟨(-81575 : ℚ) / 1152921504606846976, (81577 : ℚ) / 1152921504606846976⟩, ⟨(-11435 : ℚ) / 144115188075855872, (91481 : ℚ) / 1152921504606846976⟩, ⟨(-43327 : ℚ) / 1152921504606846976, (43327 : ℚ) / 1152921504606846976⟩], ![⟨(-769933 : ℚ) / 1152921504606846976, (769933 : ℚ) / 1152921504606846976⟩, ⟨(-863621 : ℚ) / 1152921504606846976, (431809 : ℚ) / 576460752303423488⟩, ⟨(-416447 : ℚ) / 1152921504606846976, (104111 : ℚ) / 288230376151711744⟩]]

def state8 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state8, box8⟩

end ABCFlow.Leg6Tangent.Q0
