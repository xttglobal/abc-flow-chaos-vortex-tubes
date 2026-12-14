/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State104
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box104 : Fin 2 → JetChecker.Box := ![![⟨(-30376646825 : ℚ) / 576460752303423488, (60753294059 : ℚ) / 1152921504606846976⟩, ⟨(-18456176483 : ℚ) / 576460752303423488, (36912353285 : ℚ) / 1152921504606846976⟩, ⟨(-129780237 : ℚ) / 576460752303423488, (259560473 : ℚ) / 1152921504606846976⟩], ![⟨(-249457651709 : ℚ) / 288230376151711744, (997830606373 : ℚ) / 1152921504606846976⟩, ⟨(-589044657357 : ℚ) / 1152921504606846976, (589044657147 : ℚ) / 1152921504606846976⟩, ⟨(-3610652255 : ℚ) / 1152921504606846976, (1805326127 : ℚ) / 576460752303423488⟩]]

def state104 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state104, box104⟩

end ABCFlow.Leg6Tangent.Q1
