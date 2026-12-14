/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0State120
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def box120 : Fin 2 → JetChecker.Box := ![![⟨(-287753510797 : ℚ) / 144115188075855872, (575507021591 : ℚ) / 288230376151711744⟩, ⟨(-511479237429 : ℚ) / 576460752303423488, (63934904677 : ℚ) / 72057594037927936⟩, ⟨(-356574433755 : ℚ) / 1152921504606846976, (356574433739 : ℚ) / 1152921504606846976⟩], ![⟨(-7479172419007 : ℚ) / 576460752303423488, (3739586209553 : ℚ) / 288230376151711744⟩, ⟨(-6508390103233 : ℚ) / 1152921504606846976, (6508390103263 : ℚ) / 1152921504606846976⟩, ⟨(-2232037350581 : ℚ) / 1152921504606846976, (2232037350595 : ℚ) / 1152921504606846976⟩]]

def state120 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q0.state120, box120⟩

end ABCFlow.N0ReturnTangent.Q0
