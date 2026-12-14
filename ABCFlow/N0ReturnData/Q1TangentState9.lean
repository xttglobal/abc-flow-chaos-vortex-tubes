/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1State9
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def box9 : Fin 2 → JetChecker.Box := ![![⟨(-47717 : ℚ) / 576460752303423488, (47717 : ℚ) / 576460752303423488⟩, ⟨(-22133 : ℚ) / 288230376151711744, (88531 : ℚ) / 1152921504606846976⟩, ⟨(-8117 : ℚ) / 144115188075855872, (16235 : ℚ) / 288230376151711744⟩], ![⟨(-11102853 : ℚ) / 576460752303423488, (5551427 : ℚ) / 288230376151711744⟩, ⟨(-20700313 : ℚ) / 1152921504606846976, (2587539 : ℚ) / 144115188075855872⟩, ⟨(-3805291 : ℚ) / 288230376151711744, (3805291 : ℚ) / 288230376151711744⟩]]

def state9 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q1.state9, box9⟩

end ABCFlow.N0ReturnTangent.Q1
