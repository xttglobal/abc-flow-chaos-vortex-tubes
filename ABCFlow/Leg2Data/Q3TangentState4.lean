/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3State4
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def box4 : Fin 2 → JetChecker.Box := ![![⟨(-30697 : ℚ) / 1152921504606846976, (15349 : ℚ) / 576460752303423488⟩, ⟨(-6385 : ℚ) / 288230376151711744, (25541 : ℚ) / 1152921504606846976⟩, ⟨(-24595 : ℚ) / 1152921504606846976, (24595 : ℚ) / 1152921504606846976⟩], ![⟨(-1857421 : ℚ) / 288230376151711744, (7429683 : ℚ) / 1152921504606846976⟩, ⟨(-6210615 : ℚ) / 1152921504606846976, (6210613 : ℚ) / 1152921504606846976⟩, ⟨(-1496137 : ℚ) / 288230376151711744, (2992275 : ℚ) / 576460752303423488⟩]]

def state4 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q3.state4, box4⟩

end ABCFlow.Leg2Tangent.Q3
