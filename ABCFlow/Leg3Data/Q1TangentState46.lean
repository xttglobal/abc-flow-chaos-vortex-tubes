/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1State46
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def box46 : Fin 2 → JetChecker.Box := ![![⟨(-152441433 : ℚ) / 1152921504606846976, (38110411 : ℚ) / 288230376151711744⟩, ⟨(-15509705 : ℚ) / 576460752303423488, (15509705 : ℚ) / 576460752303423488⟩, ⟨(-24436981 : ℚ) / 1152921504606846976, (24436981 : ℚ) / 1152921504606846976⟩], ![⟨(-4527798169 : ℚ) / 288230376151711744, (18111192891 : ℚ) / 1152921504606846976⟩, ⟨(-361913059 : ℚ) / 288230376151711744, (361913061 : ℚ) / 288230376151711744⟩, ⟨(-696589407 : ℚ) / 1152921504606846976, (696589407 : ℚ) / 1152921504606846976⟩]]

def state46 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q1.state46, box46⟩

end ABCFlow.Leg3Tangent.Q1
