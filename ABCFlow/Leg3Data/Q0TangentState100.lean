/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0State100
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def box100 : Fin 2 → JetChecker.Box := ![![⟨(-551429619169 : ℚ) / 1152921504606846976, (275714809117 : ℚ) / 576460752303423488⟩, ⟨(-94640170719 : ℚ) / 1152921504606846976, (5915010669 : ℚ) / 72057594037927936⟩, ⟨(-6906050217 : ℚ) / 144115188075855872, (27624200873 : ℚ) / 576460752303423488⟩], ![⟨(-5068974869987 : ℚ) / 1152921504606846976, (5068974873359 : ℚ) / 1152921504606846976⟩, ⟨(-191549848163 : ℚ) / 288230376151711744, (47887462041 : ℚ) / 72057594037927936⟩, ⟨(-425865854985 : ℚ) / 1152921504606846976, (212932927491 : ℚ) / 576460752303423488⟩]]

def state100 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q0.state100, box100⟩

end ABCFlow.Leg3Tangent.Q0
