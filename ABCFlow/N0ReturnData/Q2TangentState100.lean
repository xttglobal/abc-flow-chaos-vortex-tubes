/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2State100
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def box100 : Fin 2 → JetChecker.Box := ![![⟨(-340050257595 : ℚ) / 576460752303423488, (170025127845 : ℚ) / 288230376151711744⟩, ⟨(-30958129133 : ℚ) / 288230376151711744, (15479064567 : ℚ) / 144115188075855872⟩, ⟨(-35084304251 : ℚ) / 576460752303423488, (35084304251 : ℚ) / 576460752303423488⟩], ![⟨(-2701648011021 : ℚ) / 576460752303423488, (2701648011735 : ℚ) / 576460752303423488⟩, ⟨(-434035376435 : ℚ) / 576460752303423488, (868070752867 : ℚ) / 1152921504606846976⟩, ⟨(-233975295745 : ℚ) / 576460752303423488, (467950591489 : ℚ) / 1152921504606846976⟩]]

def state100 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q2.state100, box100⟩

end ABCFlow.N0ReturnTangent.Q2
