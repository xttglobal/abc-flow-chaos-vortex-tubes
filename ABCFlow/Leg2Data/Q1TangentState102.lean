/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1State102
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def box102 : Fin 2 → JetChecker.Box := ![![⟨(-514615410039 : ℚ) / 1152921504606846976, (8040865755 : ℚ) / 18014398509481984⟩, ⟨(-39919075119 : ℚ) / 288230376151711744, (159676300467 : ℚ) / 1152921504606846976⟩, ⟨(-66437110617 : ℚ) / 1152921504606846976, (66437110621 : ℚ) / 1152921504606846976⟩], ![⟨(-4398004445965 : ℚ) / 1152921504606846976, (2199002222383 : ℚ) / 576460752303423488⟩, ⟨(-295716612321 : ℚ) / 288230376151711744, (147858306159 : ℚ) / 144115188075855872⟩, ⟨(-116121238397 : ℚ) / 288230376151711744, (232242476795 : ℚ) / 576460752303423488⟩]]

def state102 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q1.state102, box102⟩

end ABCFlow.Leg2Tangent.Q1
