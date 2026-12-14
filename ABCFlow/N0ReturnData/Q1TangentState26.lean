/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1State26
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def box26 : Fin 2 → JetChecker.Box := ![![⟨(-2076345 : ℚ) / 1152921504606846976, (1038175 : ℚ) / 576460752303423488⟩, ⟨(-100465 : ℚ) / 72057594037927936, (803725 : ℚ) / 576460752303423488⟩, ⟨(-80115 : ℚ) / 288230376151711744, (320459 : ℚ) / 1152921504606846976⟩], ![⟨(-113697321 : ℚ) / 288230376151711744, (56848661 : ℚ) / 144115188075855872⟩, ⟨(-349005079 : ℚ) / 1152921504606846976, (349005089 : ℚ) / 1152921504606846976⟩, ⟨(-30102471 : ℚ) / 576460752303423488, (30102471 : ℚ) / 576460752303423488⟩]]

def state26 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q1.state26, box26⟩

end ABCFlow.N0ReturnTangent.Q1
