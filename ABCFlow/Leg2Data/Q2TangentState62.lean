/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2State62
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def box62 : Fin 2 → JetChecker.Box := ![![⟨(-7230264845 : ℚ) / 1152921504606846976, (1807566717 : ℚ) / 288230376151711744⟩, ⟨(-2155907323 : ℚ) / 576460752303423488, (2155907323 : ℚ) / 576460752303423488⟩, ⟨(-2514924753 : ℚ) / 576460752303423488, (5029849509 : ℚ) / 1152921504606846976⟩], ![⟨(-23933028503 : ℚ) / 144115188075855872, (191464227931 : ℚ) / 1152921504606846976⟩, ⟨(-20381956553 : ℚ) / 576460752303423488, (20381956553 : ℚ) / 576460752303423488⟩, ⟨(-46887729813 : ℚ) / 1152921504606846976, (23443864905 : ℚ) / 576460752303423488⟩]]

def state62 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q2.state62, box62⟩

end ABCFlow.Leg2Tangent.Q2
