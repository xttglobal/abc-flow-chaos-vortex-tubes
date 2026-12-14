/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2State45
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def box45 : Fin 2 → JetChecker.Box := ![![⟨(-30671393 : ℚ) / 288230376151711744, (122685309 : ℚ) / 1152921504606846976⟩, ⟨(-12603947 : ℚ) / 576460752303423488, (6301969 : ℚ) / 288230376151711744⟩, ⟨(-19137473 : ℚ) / 1152921504606846976, (299023 : ℚ) / 18014398509481984⟩], ![⟨(-15300884325 : ℚ) / 1152921504606846976, (15300884357 : ℚ) / 1152921504606846976⟩, ⟨(-341226365 : ℚ) / 288230376151711744, (1364905455 : ℚ) / 1152921504606846976⟩, ⟨(-619080765 : ℚ) / 1152921504606846976, (309540383 : ℚ) / 576460752303423488⟩]]

def state45 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q2.state45, box45⟩

end ABCFlow.Leg3Tangent.Q2
