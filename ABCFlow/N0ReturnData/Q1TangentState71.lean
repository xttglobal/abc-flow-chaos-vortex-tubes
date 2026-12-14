/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1State71
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def box71 : Fin 2 → JetChecker.Box := ![![⟨(-4543271253 : ℚ) / 288230376151711744, (9086542741 : ℚ) / 576460752303423488⟩, ⟨(-28779939937 : ℚ) / 1152921504606846976, (14389969975 : ℚ) / 576460752303423488⟩, ⟨(-5657282047 : ℚ) / 288230376151711744, (2828641023 : ℚ) / 144115188075855872⟩], ![⟨(-49651443539 : ℚ) / 288230376151711744, (99302887387 : ℚ) / 576460752303423488⟩, ⟨(-56281966855 : ℚ) / 288230376151711744, (225127867425 : ℚ) / 1152921504606846976⟩, ⟨(-43964147671 : ℚ) / 288230376151711744, (175856590687 : ℚ) / 1152921504606846976⟩]]

def state71 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q1.state71, box71⟩

end ABCFlow.N0ReturnTangent.Q1
