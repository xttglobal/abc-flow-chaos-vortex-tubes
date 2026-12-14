/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2State40
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def box40 : Fin 2 → JetChecker.Box := ![![⟨(-48239141 : ℚ) / 1152921504606846976, (24119507 : ℚ) / 576460752303423488⟩, ⟨(-6600109 : ℚ) / 576460752303423488, (13200201 : ℚ) / 1152921504606846976⟩, ⟨(-1805873 : ℚ) / 288230376151711744, (112867 : ℚ) / 18014398509481984⟩], ![⟨(-3263740407 : ℚ) / 576460752303423488, (6527480861 : ℚ) / 1152921504606846976⟩, ⟨(-291524431 : ℚ) / 288230376151711744, (18220277 : ℚ) / 18014398509481984⟩, ⟨(-376886069 : ℚ) / 1152921504606846976, (376886067 : ℚ) / 1152921504606846976⟩]]

def state40 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q2.state40, box40⟩

end ABCFlow.N0ReturnTangent.Q2
