/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2State31
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def box31 : Fin 2 → JetChecker.Box := ![![⟨(-358303 : ℚ) / 72057594037927936, (5732821 : ℚ) / 1152921504606846976⟩, ⟨(-3727707 : ℚ) / 1152921504606846976, (3727687 : ℚ) / 1152921504606846976⟩, ⟨(-991849 : ℚ) / 1152921504606846976, (123981 : ℚ) / 144115188075855872⟩], ![⟨(-557757769 : ℚ) / 576460752303423488, (1115515549 : ℚ) / 1152921504606846976⟩, ⟨(-337762783 : ℚ) / 576460752303423488, (675525569 : ℚ) / 1152921504606846976⟩, ⟨(-65650541 : ℚ) / 576460752303423488, (131301083 : ℚ) / 1152921504606846976⟩]]

def state31 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q2.state31, box31⟩

end ABCFlow.N0ReturnTangent.Q2
