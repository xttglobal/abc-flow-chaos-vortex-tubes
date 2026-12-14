/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1State103
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def box103 : Fin 2 → JetChecker.Box := ![![⟨(-265392569919 : ℚ) / 576460752303423488, (66348142637 : ℚ) / 144115188075855872⟩, ⟨(-104616001435 : ℚ) / 576460752303423488, (209232002891 : ℚ) / 1152921504606846976⟩, ⟨(-2788066541 : ℚ) / 36028797018963968, (89218129305 : ℚ) / 1152921504606846976⟩], ![⟨(-4165532791511 : ℚ) / 1152921504606846976, (4165532793219 : ℚ) / 1152921504606846976⟩, ⟨(-88653309737 : ℚ) / 72057594037927936, (1418452955777 : ℚ) / 1152921504606846976⟩, ⟨(-570407752681 : ℚ) / 1152921504606846976, (570407752689 : ℚ) / 1152921504606846976⟩]]

def state103 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q1.state103, box103⟩

end ABCFlow.N0ReturnTangent.Q1
