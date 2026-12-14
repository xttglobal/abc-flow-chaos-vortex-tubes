/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2State36
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def box36 : Fin 2 → JetChecker.Box := ![![⟨(-19568535 : ℚ) / 1152921504606846976, (9784235 : ℚ) / 576460752303423488⟩, ⟨(-1901557 : ℚ) / 288230376151711744, (7606207 : ℚ) / 1152921504606846976⟩, ⟨(-377893 : ℚ) / 144115188075855872, (3023141 : ℚ) / 1152921504606846976⟩], ![⟨(-787695253 : ℚ) / 288230376151711744, (3150781037 : ℚ) / 1152921504606846976⟩, ⟨(-493318569 : ℚ) / 576460752303423488, (493318571 : ℚ) / 576460752303423488⟩, ⟨(-124053421 : ℚ) / 576460752303423488, (124053421 : ℚ) / 576460752303423488⟩]]

def state36 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q2.state36, box36⟩

end ABCFlow.N0ReturnTangent.Q2
