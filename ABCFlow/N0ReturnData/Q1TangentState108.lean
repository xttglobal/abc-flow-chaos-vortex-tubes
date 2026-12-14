/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1State108
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def box108 : Fin 2 → JetChecker.Box := ![![⟨(-350108851461 : ℚ) / 1152921504606846976, (87527213039 : ℚ) / 288230376151711744⟩, ⟨(-140771779669 : ℚ) / 576460752303423488, (281543559363 : ℚ) / 1152921504606846976⟩, ⟨(-218725324493 : ℚ) / 1152921504606846976, (218725324477 : ℚ) / 1152921504606846976⟩], ![⟨(-2662162194231 : ℚ) / 1152921504606846976, (2662162195179 : ℚ) / 1152921504606846976⟩, ⟨(-935557659589 : ℚ) / 576460752303423488, (1871115319159 : ℚ) / 1152921504606846976⟩, ⟨(-1376061573957 : ℚ) / 1152921504606846976, (344015393493 : ℚ) / 288230376151711744⟩]]

def state108 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q1.state108, box108⟩

end ABCFlow.N0ReturnTangent.Q1
