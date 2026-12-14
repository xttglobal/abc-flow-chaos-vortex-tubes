/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State115
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box115 : Fin 2 → JetChecker.Box := ![![⟨(-94124439499 : ℚ) / 288230376151711744, (376497756975 : ℚ) / 1152921504606846976⟩, ⟨(-12404509431 : ℚ) / 576460752303423488, (24809018855 : ℚ) / 1152921504606846976⟩, ⟨(-995516929 : ℚ) / 576460752303423488, (1991033857 : ℚ) / 1152921504606846976⟩], ![⟨(-6101401330357 : ℚ) / 1152921504606846976, (6101401330091 : ℚ) / 1152921504606846976⟩, ⟨(-376848276497 : ℚ) / 1152921504606846976, (376848276463 : ℚ) / 1152921504606846976⟩, ⟨(-3757554739 : ℚ) / 288230376151711744, (7515109477 : ℚ) / 576460752303423488⟩]]

def state115 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state115, box115⟩

end ABCFlow.Leg6Tangent.Q3
