/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2State9
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def box9 : Fin 2 → JetChecker.Box := ![![⟨(-23859 : ℚ) / 288230376151711744, (23859 : ℚ) / 288230376151711744⟩, ⟨(-88537 : ℚ) / 1152921504606846976, (44267 : ℚ) / 576460752303423488⟩, ⟨(-16237 : ℚ) / 288230376151711744, (32473 : ℚ) / 576460752303423488⟩], ![⟨(-22205095 : ℚ) / 1152921504606846976, (2775637 : ℚ) / 144115188075855872⟩, ⟨(-5174929 : ℚ) / 288230376151711744, (10349859 : ℚ) / 576460752303423488⟩, ⟨(-15221779 : ℚ) / 1152921504606846976, (7610889 : ℚ) / 576460752303423488⟩]]

def state9 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q2.state9, box9⟩

end ABCFlow.N0ReturnTangent.Q2
