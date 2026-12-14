/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1State75
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def box75 : Fin 2 → JetChecker.Box := ![![⟨(-34870999785 : ℚ) / 1152921504606846976, (34870999377 : ℚ) / 1152921504606846976⟩, ⟨(-16329148105 : ℚ) / 576460752303423488, (32658296201 : ℚ) / 1152921504606846976⟩, ⟨(-15925840173 : ℚ) / 576460752303423488, (15925840175 : ℚ) / 576460752303423488⟩], ![⟨(-333675435665 : ℚ) / 1152921504606846976, (333675435375 : ℚ) / 1152921504606846976⟩, ⟨(-34459666087 : ℚ) / 144115188075855872, (275677328689 : ℚ) / 1152921504606846976⟩, ⟨(-66830597359 : ℚ) / 288230376151711744, (4176912335 : ℚ) / 18014398509481984⟩]]

def state75 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q1.state75, box75⟩

end ABCFlow.Leg2Tangent.Q1
