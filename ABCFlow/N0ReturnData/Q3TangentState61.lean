/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3State61
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def box61 : Fin 2 → JetChecker.Box := ![![⟨(-6662789913 : ℚ) / 1152921504606846976, (6662790473 : ℚ) / 1152921504606846976⟩, ⟨(-3555172577 : ℚ) / 1152921504606846976, (3555172581 : ℚ) / 1152921504606846976⟩, ⟨(-4181489659 : ℚ) / 1152921504606846976, (4181489659 : ℚ) / 1152921504606846976⟩], ![⟨(-90717261781 : ℚ) / 576460752303423488, (181434521721 : ℚ) / 1152921504606846976⟩, ⟨(-2013540313 : ℚ) / 72057594037927936, (16108322499 : ℚ) / 576460752303423488⟩, ⟨(-9308313203 : ℚ) / 288230376151711744, (9308313203 : ℚ) / 288230376151711744⟩]]

def state61 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q3.state61, box61⟩

end ABCFlow.N0ReturnTangent.Q3
