/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1State59
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def box59 : Fin 2 → JetChecker.Box := ![![⟨(-1053490419 : ℚ) / 288230376151711744, (2106981293 : ℚ) / 576460752303423488⟩, ⟨(-130245895 : ℚ) / 72057594037927936, (260491791 : ℚ) / 144115188075855872⟩, ⟨(-982769395 : ℚ) / 576460752303423488, (491384697 : ℚ) / 288230376151711744⟩], ![⟨(-36863507197 : ℚ) / 288230376151711744, (73727014993 : ℚ) / 576460752303423488⟩, ⟨(-2541951211 : ℚ) / 144115188075855872, (5083902423 : ℚ) / 288230376151711744⟩, ⟨(-2343342187 : ℚ) / 144115188075855872, (2343342187 : ℚ) / 144115188075855872⟩]]

def state59 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q1.state59, box59⟩

end ABCFlow.N0ReturnTangent.Q1
