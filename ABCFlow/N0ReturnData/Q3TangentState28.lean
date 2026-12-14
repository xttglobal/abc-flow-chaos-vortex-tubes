/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3State28
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def box28 : Fin 2 → JetChecker.Box := ![![⟨(-194707 : ℚ) / 72057594037927936, (3115307 : ℚ) / 1152921504606846976⟩, ⟨(-2284969 : ℚ) / 1152921504606846976, (2284987 : ℚ) / 1152921504606846976⟩, ⟨(-500483 : ℚ) / 1152921504606846976, (1955 : ℚ) / 4503599627370496⟩], ![⟨(-656981271 : ℚ) / 1152921504606846976, (656981257 : ℚ) / 1152921504606846976⟩, ⟨(-234912217 : ℚ) / 576460752303423488, (469824423 : ℚ) / 1152921504606846976⟩, ⟨(-41664967 : ℚ) / 576460752303423488, (41664967 : ℚ) / 576460752303423488⟩]]

def state28 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q3.state28, box28⟩

end ABCFlow.N0ReturnTangent.Q3
