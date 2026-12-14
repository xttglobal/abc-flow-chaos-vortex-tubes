/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1State25
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def box25 : Fin 2 → JetChecker.Box := ![![⟨(-395249 : ℚ) / 288230376151711744, (24703 : ℚ) / 18014398509481984⟩, ⟨(-1248489 : ℚ) / 1152921504606846976, (1248477 : ℚ) / 1152921504606846976⟩, ⟨(-241303 : ℚ) / 1152921504606846976, (30163 : ℚ) / 144115188075855872⟩], ![⟨(-377692575 : ℚ) / 1152921504606846976, (377692569 : ℚ) / 1152921504606846976⟩, ⟨(-148512119 : ℚ) / 576460752303423488, (148512117 : ℚ) / 576460752303423488⟩, ⟨(-25574087 : ℚ) / 576460752303423488, (51148173 : ℚ) / 1152921504606846976⟩]]

def state25 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q1.state25, box25⟩

end ABCFlow.Leg2Tangent.Q1
