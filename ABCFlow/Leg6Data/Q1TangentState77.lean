/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State77
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box77 : Fin 2 → JetChecker.Box := ![![⟨(-2683570605 : ℚ) / 1152921504606846976, (2683570591 : ℚ) / 1152921504606846976⟩, ⟨(-1150934865 : ℚ) / 1152921504606846976, (1150934867 : ℚ) / 1152921504606846976⟩, ⟨(-261502701 : ℚ) / 288230376151711744, (523005395 : ℚ) / 576460752303423488⟩], ![⟨(-30039591103 : ℚ) / 576460752303423488, (30039591057 : ℚ) / 576460752303423488⟩, ⟨(-18345780793 : ℚ) / 1152921504606846976, (9172890401 : ℚ) / 576460752303423488⟩, ⟨(-16693039765 : ℚ) / 1152921504606846976, (521657493 : ℚ) / 36028797018963968⟩]]

def state77 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state77, box77⟩

end ABCFlow.Leg6Tangent.Q1
