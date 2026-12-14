/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0State66
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def box66 : Fin 2 → JetChecker.Box := ![![⟨(-6226232065 : ℚ) / 576460752303423488, (1556558005 : ℚ) / 144115188075855872⟩, ⟨(-13237532757 : ℚ) / 1152921504606846976, (13237532757 : ℚ) / 1152921504606846976⟩, ⟨(-11193882395 : ℚ) / 1152921504606846976, (5596941197 : ℚ) / 576460752303423488⟩], ![⟨(-25056798837 : ℚ) / 144115188075855872, (100227195567 : ℚ) / 576460752303423488⟩, ⟨(-52852644427 : ℚ) / 576460752303423488, (105705288855 : ℚ) / 1152921504606846976⟩, ⟨(-11114093335 : ℚ) / 144115188075855872, (88912746681 : ℚ) / 1152921504606846976⟩]]

def state66 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q0.state66, box66⟩

end ABCFlow.N0ReturnTangent.Q0
