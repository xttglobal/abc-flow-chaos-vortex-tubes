/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1State82
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def box82 : Fin 2 → JetChecker.Box := ![![⟨(-104420071955 : ℚ) / 1152921504606846976, (104420073099 : ℚ) / 1152921504606846976⟩, ⟨(-22004190387 : ℚ) / 576460752303423488, (22004190391 : ℚ) / 576460752303423488⟩, ⟨(-68642016641 : ℚ) / 1152921504606846976, (68642016641 : ℚ) / 1152921504606846976⟩], ![⟨(-453450954345 : ℚ) / 576460752303423488, (906901907245 : ℚ) / 1152921504606846976⟩, ⟨(-44979344449 : ℚ) / 144115188075855872, (179917377793 : ℚ) / 576460752303423488⟩, ⟨(-140012903567 : ℚ) / 288230376151711744, (280025807137 : ℚ) / 576460752303423488⟩]]

def state82 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q1.state82, box82⟩

end ABCFlow.Leg4Tangent.Q1
