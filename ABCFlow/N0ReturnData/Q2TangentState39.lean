/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2State39
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def box39 : Fin 2 → JetChecker.Box := ![![⟨(-9670349 : ℚ) / 288230376151711744, (4835161 : ℚ) / 144115188075855872⟩, ⟨(-11457575 : ℚ) / 1152921504606846976, (11457557 : ℚ) / 1152921504606846976⟩, ⟨(-5807255 : ℚ) / 1152921504606846976, (1451813 : ℚ) / 288230376151711744⟩], ![⟨(-5471288877 : ℚ) / 1152921504606846976, (2735644459 : ℚ) / 576460752303423488⟩, ⟨(-562805827 : ℚ) / 576460752303423488, (562805829 : ℚ) / 576460752303423488⟩, ⟨(-340983589 : ℚ) / 1152921504606846976, (85245897 : ℚ) / 288230376151711744⟩]]

def state39 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q2.state39, box39⟩

end ABCFlow.N0ReturnTangent.Q2
