/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State56
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box56 : Fin 2 → JetChecker.Box := ![![⟨(-1103351827 : ℚ) / 1152921504606846976, (1103351781 : ℚ) / 1152921504606846976⟩, ⟨(-70737589 : ℚ) / 1152921504606846976, (70737585 : ℚ) / 1152921504606846976⟩, ⟨(-2524655 : ℚ) / 36028797018963968, (10098619 : ℚ) / 144115188075855872⟩], ![⟨(-16685595035 : ℚ) / 576460752303423488, (33371190063 : ℚ) / 1152921504606846976⟩, ⟨(-1045800331 : ℚ) / 576460752303423488, (2091600659 : ℚ) / 1152921504606846976⟩, ⟨(-2436511947 : ℚ) / 1152921504606846976, (2436511943 : ℚ) / 1152921504606846976⟩]]

def state56 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state56, box56⟩

end ABCFlow.Leg6Tangent.Q2
