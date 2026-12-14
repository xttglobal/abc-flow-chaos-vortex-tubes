/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3State117
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def box117 : Fin 2 → JetChecker.Box := ![![⟨(-551685122607 : ℚ) / 576460752303423488, (1103370245193 : ℚ) / 1152921504606846976⟩, ⟨(-775619212687 : ℚ) / 1152921504606846976, (193904803177 : ℚ) / 288230376151711744⟩, ⟨(-324046175463 : ℚ) / 1152921504606846976, (81011543869 : ℚ) / 288230376151711744⟩], ![⟨(-1975168703743 : ℚ) / 288230376151711744, (7900674814363 : ℚ) / 1152921504606846976⟩, ⟨(-5382146221207 : ℚ) / 1152921504606846976, (5382146221181 : ℚ) / 1152921504606846976⟩, ⟨(-2209233298377 : ℚ) / 1152921504606846976, (138077081147 : ℚ) / 72057594037927936⟩]]

def state117 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q3.state117, box117⟩

end ABCFlow.Leg2Tangent.Q3
