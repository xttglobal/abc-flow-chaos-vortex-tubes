/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3State15
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def box15 : Fin 2 → JetChecker.Box := ![![⟨(-89431 : ℚ) / 288230376151711744, (89429 : ℚ) / 288230376151711744⟩, ⟨(-250559 : ℚ) / 1152921504606846976, (62641 : ℚ) / 288230376151711744⟩, ⟨(-107105 : ℚ) / 1152921504606846976, (107105 : ℚ) / 1152921504606846976⟩], ![⟨(-83994449 : ℚ) / 1152921504606846976, (83994449 : ℚ) / 1152921504606846976⟩, ⟨(-58955571 : ℚ) / 1152921504606846976, (58955567 : ℚ) / 1152921504606846976⟩, ⟨(-6303185 : ℚ) / 288230376151711744, (12606369 : ℚ) / 576460752303423488⟩]]

def state15 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q3.state15, box15⟩

end ABCFlow.N0ReturnTangent.Q3
