/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1State47
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def box47 : Fin 2 → JetChecker.Box := ![![⟨(-222189763 : ℚ) / 1152921504606846976, (111094965 : ℚ) / 576460752303423488⟩, ⟨(-23034291 : ℚ) / 576460752303423488, (23034295 : ℚ) / 576460752303423488⟩, ⟨(-4698849 : ℚ) / 144115188075855872, (37590791 : ℚ) / 1152921504606846976⟩], ![⟨(-5393866805 : ℚ) / 288230376151711744, (21575467441 : ℚ) / 1152921504606846976⟩, ⟨(-396803457 : ℚ) / 288230376151711744, (1587213833 : ℚ) / 1152921504606846976⟩, ⟨(-411115719 : ℚ) / 576460752303423488, (822231439 : ℚ) / 1152921504606846976⟩]]

def state47 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q1.state47, box47⟩

end ABCFlow.N0ReturnTangent.Q1
