/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1State49
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def box49 : Fin 2 → JetChecker.Box := ![![⟨(-348836353 : ℚ) / 1152921504606846976, (348836583 : ℚ) / 1152921504606846976⟩, ⟨(-38169281 : ℚ) / 576460752303423488, (76338571 : ℚ) / 1152921504606846976⟩, ⟨(-32683221 : ℚ) / 576460752303423488, (65366441 : ℚ) / 1152921504606846976⟩], ![⟨(-30266869411 : ℚ) / 1152921504606846976, (15133434857 : ℚ) / 576460752303423488⟩, ⟨(-1916250743 : ℚ) / 1152921504606846976, (479062687 : ℚ) / 288230376151711744⟩, ⟨(-1129197159 : ℚ) / 1152921504606846976, (1129197159 : ℚ) / 1152921504606846976⟩]]

def state49 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q1.state49, box49⟩

end ABCFlow.N0ReturnTangent.Q1
