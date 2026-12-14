/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2State126
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def box126 : Fin 2 → JetChecker.Box := ![![⟨(-5342196958033 : ℚ) / 1152921504606846976, (5342196955859 : ℚ) / 1152921504606846976⟩, ⟨(-387412839315 : ℚ) / 576460752303423488, (774825678631 : ℚ) / 1152921504606846976⟩, ⟨(-27410693649 : ℚ) / 144115188075855872, (219285549187 : ℚ) / 1152921504606846976⟩], ![⟨(-8674940473907 : ℚ) / 288230376151711744, (17349880948245 : ℚ) / 576460752303423488⟩, ⟨(-1233718893523 : ℚ) / 288230376151711744, (2467437787041 : ℚ) / 576460752303423488⟩, ⟨(-343601547379 : ℚ) / 288230376151711744, (171800773689 : ℚ) / 144115188075855872⟩]]

def state126 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q2.state126, box126⟩

end ABCFlow.N0ReturnTangent.Q2
