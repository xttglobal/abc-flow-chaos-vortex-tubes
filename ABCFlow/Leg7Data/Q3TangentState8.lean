/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3State8
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def box8 : Fin 2 → JetChecker.Box := ![![⟨(-71597 : ℚ) / 1152921504606846976, (71599 : ℚ) / 1152921504606846976⟩, ⟨(-17957 : ℚ) / 288230376151711744, (17957 : ℚ) / 288230376151711744⟩, ⟨(-51285 : ℚ) / 1152921504606846976, (12821 : ℚ) / 288230376151711744⟩], ![⟨(-16153787 : ℚ) / 1152921504606846976, (8076895 : ℚ) / 576460752303423488⟩, ⟨(-4069193 : ℚ) / 288230376151711744, (8138387 : ℚ) / 576460752303423488⟩, ⟨(-2910237 : ℚ) / 288230376151711744, (2910237 : ℚ) / 288230376151711744⟩]]

def state8 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q3.state8, box8⟩

end ABCFlow.Leg7Tangent.Q3
