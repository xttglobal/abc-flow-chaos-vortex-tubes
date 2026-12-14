/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1State53
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def box53 : Fin 2 → JetChecker.Box := ![![⟨(-914314239 : ℚ) / 1152921504606846976, (457157335 : ℚ) / 576460752303423488⟩, ⟨(-132816129 : ℚ) / 576460752303423488, (33204033 : ℚ) / 144115188075855872⟩, ⟨(-57103611 : ℚ) / 288230376151711744, (57103611 : ℚ) / 288230376151711744⟩], ![⟨(-14879238343 : ℚ) / 288230376151711744, (29758476969 : ℚ) / 576460752303423488⟩, ⟨(-3817008309 : ℚ) / 1152921504606846976, (1908504157 : ℚ) / 576460752303423488⟩, ⟨(-1383047803 : ℚ) / 576460752303423488, (2766095607 : ℚ) / 1152921504606846976⟩]]

def state53 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q1.state53, box53⟩

end ABCFlow.N0ReturnTangent.Q1
