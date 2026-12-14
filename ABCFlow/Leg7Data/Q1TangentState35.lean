/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1State35
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def box35 : Fin 2 → JetChecker.Box := ![![⟨(-15702453 : ℚ) / 1152921504606846976, (7851175 : ℚ) / 576460752303423488⟩, ⟨(-3784463 : ℚ) / 576460752303423488, (1892221 : ℚ) / 288230376151711744⟩, ⟨(-2636271 : ℚ) / 1152921504606846976, (164767 : ℚ) / 72057594037927936⟩], ![⟨(-2617876135 : ℚ) / 1152921504606846976, (2617876147 : ℚ) / 1152921504606846976⟩, ⟨(-543385005 : ℚ) / 576460752303423488, (271692503 : ℚ) / 288230376151711744⟩, ⟨(-257102055 : ℚ) / 1152921504606846976, (128551027 : ℚ) / 576460752303423488⟩]]

def state35 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q1.state35, box35⟩

end ABCFlow.Leg7Tangent.Q1
