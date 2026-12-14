/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1State28
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def box28 : Fin 2 → JetChecker.Box := ![![⟨(-3317169 : ℚ) / 1152921504606846976, (3317173 : ℚ) / 1152921504606846976⟩, ⟨(-2438781 : ℚ) / 1152921504606846976, (1219389 : ℚ) / 576460752303423488⟩, ⟨(-534711 : ℚ) / 1152921504606846976, (534711 : ℚ) / 1152921504606846976⟩], ![⟨(-657705035 : ℚ) / 1152921504606846976, (164426261 : ℚ) / 288230376151711744⟩, ⟨(-471715901 : ℚ) / 1152921504606846976, (117928977 : ℚ) / 288230376151711744⟩, ⟨(-41986861 : ℚ) / 576460752303423488, (41986861 : ℚ) / 576460752303423488⟩]]

def state28 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q1.state28, box28⟩

end ABCFlow.Leg8Tangent.Q1
