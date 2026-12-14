/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0State77
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def box77 : Fin 2 → JetChecker.Box := ![![⟨(-28705641543 : ℚ) / 576460752303423488, (57411283047 : ℚ) / 1152921504606846976⟩, ⟨(-2292974849 : ℚ) / 72057594037927936, (36687597581 : ℚ) / 1152921504606846976⟩, ⟨(-47790206963 : ℚ) / 1152921504606846976, (23895103479 : ℚ) / 576460752303423488⟩], ![⟨(-241865251055 : ℚ) / 576460752303423488, (120932625569 : ℚ) / 288230376151711744⟩, ⟨(-285158560135 : ℚ) / 1152921504606846976, (285158560135 : ℚ) / 1152921504606846976⟩, ⟨(-184894999267 : ℚ) / 576460752303423488, (369789998537 : ℚ) / 1152921504606846976⟩]]

def state77 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q0.state77, box77⟩

end ABCFlow.N0ReturnTangent.Q0
