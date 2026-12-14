/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1State50
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def box50 : Fin 2 → JetChecker.Box := ![![⟨(-110037827 : ℚ) / 288230376151711744, (220075789 : ℚ) / 576460752303423488⟩, ⟨(-101392239 : ℚ) / 1152921504606846976, (101392247 : ℚ) / 1152921504606846976⟩, ⟨(-22019659 : ℚ) / 288230376151711744, (88078635 : ℚ) / 1152921504606846976⟩], ![⟨(-35855784305 : ℚ) / 1152921504606846976, (8963946165 : ℚ) / 288230376151711744⟩, ⟨(-2176702969 : ℚ) / 1152921504606846976, (1088351487 : ℚ) / 576460752303423488⟩, ⟨(-683700691 : ℚ) / 576460752303423488, (683700691 : ℚ) / 576460752303423488⟩]]

def state50 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q1.state50, box50⟩

end ABCFlow.N0ReturnTangent.Q1
