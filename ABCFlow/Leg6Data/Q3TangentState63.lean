/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State63
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box63 : Fin 2 → JetChecker.Box := ![![⟨(-1339223623 : ℚ) / 576460752303423488, (2678447019 : ℚ) / 1152921504606846976⟩, ⟨(-151490099 : ℚ) / 1152921504606846976, (151490101 : ℚ) / 1152921504606846976⟩, ⟨(-128592239 : ℚ) / 1152921504606846976, (64296119 : ℚ) / 576460752303423488⟩], ![⟨(-79351468645 : ℚ) / 1152921504606846976, (79351468707 : ℚ) / 1152921504606846976⟩, ⟨(-812362715 : ℚ) / 288230376151711744, (812362715 : ℚ) / 288230376151711744⟩, ⟨(-690074531 : ℚ) / 288230376151711744, (2760298125 : ℚ) / 1152921504606846976⟩]]

def state63 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state63, box63⟩

end ABCFlow.Leg6Tangent.Q3
