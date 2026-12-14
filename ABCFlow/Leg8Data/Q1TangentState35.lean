/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1State35
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def box35 : Fin 2 → JetChecker.Box := ![![⟨(-4116815 : ℚ) / 288230376151711744, (16467265 : ℚ) / 1152921504606846976⟩, ⟨(-7145433 : ℚ) / 1152921504606846976, (7145429 : ℚ) / 1152921504606846976⟩, ⟨(-1302013 : ℚ) / 576460752303423488, (2604025 : ℚ) / 1152921504606846976⟩], ![⟨(-2599377117 : ℚ) / 1152921504606846976, (2599377147 : ℚ) / 1152921504606846976⟩, ⟨(-3696435 : ℚ) / 4503599627370496, (946287369 : ℚ) / 1152921504606846976⟩, ⟨(-112300179 : ℚ) / 576460752303423488, (112300179 : ℚ) / 576460752303423488⟩]]

def state35 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q1.state35, box35⟩

end ABCFlow.Leg8Tangent.Q1
