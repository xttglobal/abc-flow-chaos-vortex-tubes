/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State67
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box67 : Fin 2 → JetChecker.Box := ![![⟨(-382379115 : ℚ) / 144115188075855872, (3059032799 : ℚ) / 1152921504606846976⟩, ⟨(-333809557 : ℚ) / 1152921504606846976, (166904779 : ℚ) / 576460752303423488⟩, ⟨(-371569327 : ℚ) / 1152921504606846976, (185784659 : ℚ) / 576460752303423488⟩], ![⟨(-43909759589 : ℚ) / 576460752303423488, (87819519025 : ℚ) / 1152921504606846976⟩, ⟨(-2912483061 : ℚ) / 576460752303423488, (5824966117 : ℚ) / 1152921504606846976⟩, ⟨(-203257865 : ℚ) / 36028797018963968, (1626062919 : ℚ) / 288230376151711744⟩]]

def state67 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state67, box67⟩

end ABCFlow.Leg6Tangent.Q0
