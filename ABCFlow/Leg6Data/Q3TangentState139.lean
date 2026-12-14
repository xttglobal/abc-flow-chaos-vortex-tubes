/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State139
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box139 : Fin 2 → JetChecker.Box := ![![⟨(-528537121375 : ℚ) / 1152921504606846976, (132134280171 : ℚ) / 288230376151711744⟩, ⟨(-36329236875 : ℚ) / 288230376151711744, (145316947497 : ℚ) / 1152921504606846976⟩, ⟨(-93613144297 : ℚ) / 576460752303423488, (187226288597 : ℚ) / 1152921504606846976⟩], ![⟨(-765555289943 : ℚ) / 144115188075855872, (6124442319395 : ℚ) / 1152921504606846976⟩, ⟨(-527308963291 : ℚ) / 576460752303423488, (1054617926555 : ℚ) / 1152921504606846976⟩, ⟨(-1179278299379 : ℚ) / 1152921504606846976, (1179278299373 : ℚ) / 1152921504606846976⟩]]

def state139 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state139, box139⟩

end ABCFlow.Leg6Tangent.Q3
