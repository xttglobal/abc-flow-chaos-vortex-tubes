/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State8
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box8 : Fin 2 → JetChecker.Box := ![![⟨(-81567 : ℚ) / 1152921504606846976, (40783 : ℚ) / 576460752303423488⟩, ⟨(-22869 : ℚ) / 288230376151711744, (91479 : ℚ) / 1152921504606846976⟩, ⟨(-43327 : ℚ) / 1152921504606846976, (21663 : ℚ) / 576460752303423488⟩], ![⟨(-769835 : ℚ) / 1152921504606846976, (769837 : ℚ) / 1152921504606846976⟩, ⟨(-863605 : ℚ) / 1152921504606846976, (863605 : ℚ) / 1152921504606846976⟩, ⟨(-416435 : ℚ) / 1152921504606846976, (208217 : ℚ) / 576460752303423488⟩]]

def state8 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state8, box8⟩

end ABCFlow.Leg6Tangent.Q3
