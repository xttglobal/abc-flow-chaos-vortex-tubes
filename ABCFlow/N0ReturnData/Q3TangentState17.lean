/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3State17
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def box17 : Fin 2 → JetChecker.Box := ![![⟨(-228069 : ℚ) / 576460752303423488, (7127 : ℚ) / 18014398509481984⟩, ⟨(-344515 : ℚ) / 1152921504606846976, (344521 : ℚ) / 1152921504606846976⟩, ⟨(-105781 : ℚ) / 1152921504606846976, (52891 : ℚ) / 576460752303423488⟩], ![⟨(-6671075 : ℚ) / 72057594037927936, (53368599 : ℚ) / 576460752303423488⟩, ⟨(-80686029 : ℚ) / 1152921504606846976, (10085753 : ℚ) / 144115188075855872⟩, ⟨(-12272685 : ℚ) / 576460752303423488, (24545367 : ℚ) / 1152921504606846976⟩]]

def state17 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q3.state17, box17⟩

end ABCFlow.N0ReturnTangent.Q3
