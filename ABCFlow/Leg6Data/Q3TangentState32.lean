/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State32
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box32 : Fin 2 → JetChecker.Box := ![![⟨(-40092533 : ℚ) / 1152921504606846976, (20046281 : ℚ) / 576460752303423488⟩, ⟨(-30688571 : ℚ) / 1152921504606846976, (30688589 : ℚ) / 1152921504606846976⟩, ⟨(-24006619 : ℚ) / 1152921504606846976, (24006617 : ℚ) / 1152921504606846976⟩], ![⟨(-234738947 : ℚ) / 288230376151711744, (938955791 : ℚ) / 1152921504606846976⟩, ⟨(-403961765 : ℚ) / 576460752303423488, (807923531 : ℚ) / 1152921504606846976⟩, ⟨(-336090705 : ℚ) / 576460752303423488, (168045353 : ℚ) / 288230376151711744⟩]]

def state32 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state32, box32⟩

end ABCFlow.Leg6Tangent.Q3
