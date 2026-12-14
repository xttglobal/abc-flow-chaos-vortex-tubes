/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State99
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box99 : Fin 2 → JetChecker.Box := ![![⟨(-22642870327 : ℚ) / 1152921504606846976, (707589701 : ℚ) / 36028797018963968⟩, ⟨(-11610615491 : ℚ) / 576460752303423488, (23221231185 : ℚ) / 1152921504606846976⟩, ⟨(-131274553 : ℚ) / 576460752303423488, (262549105 : ℚ) / 1152921504606846976⟩], ![⟨(-383933364789 : ℚ) / 1152921504606846976, (383933364569 : ℚ) / 1152921504606846976⟩, ⟨(-46380462413 : ℚ) / 144115188075855872, (371043699169 : ℚ) / 1152921504606846976⟩, ⟨(-1016622773 : ℚ) / 288230376151711744, (1016622773 : ℚ) / 288230376151711744⟩]]

def state99 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state99, box99⟩

end ABCFlow.Leg6Tangent.Q1
