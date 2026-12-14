/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1State76
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def box76 : Fin 2 → JetChecker.Box := ![![⟨(-6008993083 : ℚ) / 144115188075855872, (48071944989 : ℚ) / 1152921504606846976⟩, ⟨(-36969872457 : ℚ) / 1152921504606846976, (18484936237 : ℚ) / 576460752303423488⟩, ⟨(-20945309123 : ℚ) / 576460752303423488, (327270455 : ℚ) / 9007199254740992⟩], ![⟨(-25778000277 : ℚ) / 72057594037927936, (51556000607 : ℚ) / 144115188075855872⟩, ⟨(-287959677699 : ℚ) / 1152921504606846976, (287959677701 : ℚ) / 1152921504606846976⟩, ⟨(-162308811915 : ℚ) / 576460752303423488, (324617623839 : ℚ) / 1152921504606846976⟩]]

def state76 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q1.state76, box76⟩

end ABCFlow.N0ReturnTangent.Q1
