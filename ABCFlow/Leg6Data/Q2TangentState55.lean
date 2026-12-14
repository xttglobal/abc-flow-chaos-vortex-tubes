/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State55
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box55 : Fin 2 → JetChecker.Box := ![![⟨(-475781801 : ℚ) / 576460752303423488, (951563563 : ℚ) / 1152921504606846976⟩, ⟨(-17523149 : ℚ) / 288230376151711744, (70092591 : ℚ) / 1152921504606846976⟩, ⟨(-45576667 : ℚ) / 576460752303423488, (22788331 : ℚ) / 288230376151711744⟩], ![⟨(-28802328669 : ℚ) / 1152921504606846976, (28802328663 : ℚ) / 1152921504606846976⟩, ⟨(-2096647699 : ℚ) / 1152921504606846976, (2096647697 : ℚ) / 1152921504606846976⟩, ⟨(-2778784911 : ℚ) / 1152921504606846976, (1389392453 : ℚ) / 576460752303423488⟩]]

def state55 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state55, box55⟩

end ABCFlow.Leg6Tangent.Q2
