/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2State42
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def box42 : Fin 2 → JetChecker.Box := ![![⟨(-69161711 : ℚ) / 1152921504606846976, (69161859 : ℚ) / 1152921504606846976⟩, ⟨(-16442361 : ℚ) / 1152921504606846976, (16442373 : ℚ) / 1152921504606846976⟩, ⟨(-5189047 : ℚ) / 576460752303423488, (5189047 : ℚ) / 576460752303423488⟩], ![⟨(-4604026297 : ℚ) / 576460752303423488, (9208052585 : ℚ) / 1152921504606846976⟩, ⟨(-154706501 : ℚ) / 144115188075855872, (1237652003 : ℚ) / 1152921504606846976⟩, ⟨(-227940233 : ℚ) / 576460752303423488, (455880465 : ℚ) / 1152921504606846976⟩]]

def state42 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q2.state42, box42⟩

end ABCFlow.Leg2Tangent.Q2
