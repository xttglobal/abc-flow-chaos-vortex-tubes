/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2State117
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def box117 : Fin 2 → JetChecker.Box := ![![⟨(-1257273222633 : ℚ) / 1152921504606846976, (157159152711 : ℚ) / 144115188075855872⟩, ⟨(-883354117729 : ℚ) / 1152921504606846976, (883354117731 : ℚ) / 1152921504606846976⟩, ⟨(-184181375315 : ℚ) / 576460752303423488, (184181375313 : ℚ) / 576460752303423488⟩], ![⟨(-8293289553771 : ℚ) / 1152921504606846976, (4146644777067 : ℚ) / 576460752303423488⟩, ⟨(-353094287509 : ℚ) / 72057594037927936, (5649508600135 : ℚ) / 1152921504606846976⟩, ⟨(-1157393658917 : ℚ) / 576460752303423488, (1157393658915 : ℚ) / 576460752303423488⟩]]

def state117 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q2.state117, box117⟩

end ABCFlow.N0ReturnTangent.Q2
