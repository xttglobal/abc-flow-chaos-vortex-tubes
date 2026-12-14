/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0State97
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def box97 : Fin 2 → JetChecker.Box := ![![⟨(-643202136891 : ℚ) / 1152921504606846976, (80400266963 : ℚ) / 144115188075855872⟩, ⟨(-78343381537 : ℚ) / 1152921504606846976, (78343381529 : ℚ) / 1152921504606846976⟩, ⟨(-14161758077 : ℚ) / 288230376151711744, (56647032311 : ℚ) / 1152921504606846976⟩], ![⟨(-5580741903037 : ℚ) / 1152921504606846976, (5580741903887 : ℚ) / 1152921504606846976⟩, ⟨(-622449194237 : ℚ) / 1152921504606846976, (622449194219 : ℚ) / 1152921504606846976⟩, ⟨(-54886831511 : ℚ) / 144115188075855872, (439094652099 : ℚ) / 1152921504606846976⟩]]

def state97 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q0.state97, box97⟩

end ABCFlow.Leg2Tangent.Q0
