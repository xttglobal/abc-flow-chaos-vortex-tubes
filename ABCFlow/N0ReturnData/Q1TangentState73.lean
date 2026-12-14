/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1State73
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def box73 : Fin 2 → JetChecker.Box := ![![⟨(-6470215425 : ℚ) / 288230376151711744, (12940431041 : ℚ) / 576460752303423488⟩, ⟨(-34541038671 : ℚ) / 1152921504606846976, (34541038687 : ℚ) / 1152921504606846976⟩, ⟨(-26389292089 : ℚ) / 1152921504606846976, (6597323021 : ℚ) / 288230376151711744⟩], ![⟨(-247447601759 : ℚ) / 1152921504606846976, (61861900565 : ℚ) / 288230376151711744⟩, ⟨(-134819103349 : ℚ) / 576460752303423488, (269638206701 : ℚ) / 1152921504606846976⟩, ⟨(-102355340993 : ℚ) / 576460752303423488, (204710681991 : ℚ) / 1152921504606846976⟩]]

def state73 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q1.state73, box73⟩

end ABCFlow.N0ReturnTangent.Q1
