/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1State66
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def box66 : Fin 2 → JetChecker.Box := ![![⟨(-3126354659 : ℚ) / 288230376151711744, (12505419467 : ℚ) / 1152921504606846976⟩, ⟨(-6644025003 : ℚ) / 576460752303423488, (6644025007 : ℚ) / 576460752303423488⟩, ⟨(-11231519339 : ℚ) / 1152921504606846976, (11231519337 : ℚ) / 1152921504606846976⟩], ![⟨(-100636918455 : ℚ) / 576460752303423488, (201273838005 : ℚ) / 1152921504606846976⟩, ⟨(-106240576365 : ℚ) / 1152921504606846976, (106240576369 : ℚ) / 1152921504606846976⟩, ⟨(-44662303987 : ℚ) / 576460752303423488, (11165575997 : ℚ) / 144115188075855872⟩]]

def state66 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q1.state66, box66⟩

end ABCFlow.N0ReturnTangent.Q1
