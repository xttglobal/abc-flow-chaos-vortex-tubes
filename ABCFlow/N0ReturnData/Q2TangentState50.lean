/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2State50
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def box50 : Fin 2 → JetChecker.Box := ![![⟨(-220167201 : ℚ) / 576460752303423488, (55041723 : ℚ) / 144115188075855872⟩, ⟨(-50709477 : ℚ) / 576460752303423488, (50709471 : ℚ) / 576460752303423488⟩, ⟨(-5506347 : ℚ) / 72057594037927936, (88101551 : ℚ) / 1152921504606846976⟩], ![⟨(-35873299083 : ℚ) / 1152921504606846976, (35873299309 : ℚ) / 1152921504606846976⟩, ⟨(-2179721837 : ℚ) / 1152921504606846976, (136232615 : ℚ) / 72057594037927936⟩, ⟨(-1369104915 : ℚ) / 1152921504606846976, (1369104917 : ℚ) / 1152921504606846976⟩]]

def state50 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q2.state50, box50⟩

end ABCFlow.N0ReturnTangent.Q2
