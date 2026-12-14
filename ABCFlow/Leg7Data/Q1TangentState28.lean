/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1State28
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def box28 : Fin 2 → JetChecker.Box := ![![⟨(-1585403 : ℚ) / 576460752303423488, (1585387 : ℚ) / 576460752303423488⟩, ⟨(-1194863 : ℚ) / 576460752303423488, (1194847 : ℚ) / 576460752303423488⟩, ⟨(-265235 : ℚ) / 576460752303423488, (265235 : ℚ) / 576460752303423488⟩], ![⟨(-329373141 : ℚ) / 576460752303423488, (329373143 : ℚ) / 576460752303423488⟩, ⟨(-487352851 : ℚ) / 1152921504606846976, (121838213 : ℚ) / 288230376151711744⟩, ⟨(-90787041 : ℚ) / 1152921504606846976, (90787039 : ℚ) / 1152921504606846976⟩]]

def state28 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q1.state28, box28⟩

end ABCFlow.Leg7Tangent.Q1
