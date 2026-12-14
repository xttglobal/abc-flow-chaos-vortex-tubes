/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0State57
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def box57 : Fin 2 → JetChecker.Box := ![![⟨(-322324139 : ℚ) / 144115188075855872, (2578593031 : ℚ) / 1152921504606846976⟩, ⟨(-558772913 : ℚ) / 576460752303423488, (558772913 : ℚ) / 576460752303423488⟩, ⟨(-938924175 : ℚ) / 1152921504606846976, (938924175 : ℚ) / 1152921504606846976⟩], ![⟨(-112716026643 : ℚ) / 1152921504606846976, (56358013519 : ℚ) / 576460752303423488⟩, ⟨(-731039511 : ℚ) / 72057594037927936, (11696632181 : ℚ) / 1152921504606846976⟩, ⟨(-9382602753 : ℚ) / 1152921504606846976, (9382602753 : ℚ) / 1152921504606846976⟩]]

def state57 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q0.state57, box57⟩

end ABCFlow.N0ReturnTangent.Q0
