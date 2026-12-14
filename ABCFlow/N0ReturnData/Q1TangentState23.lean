/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1State23
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def box23 : Fin 2 → JetChecker.Box := ![![⟨(-1164847 : ℚ) / 1152921504606846976, (582425 : ℚ) / 576460752303423488⟩, ⟨(-117515 : ℚ) / 144115188075855872, (940127 : ℚ) / 1152921504606846976⟩, ⟨(-180083 : ℚ) / 1152921504606846976, (90041 : ℚ) / 576460752303423488⟩], ![⟨(-131990267 : ℚ) / 576460752303423488, (263980535 : ℚ) / 1152921504606846976⟩, ⟨(-106562211 : ℚ) / 576460752303423488, (213124429 : ℚ) / 1152921504606846976⟩, ⟨(-18875669 : ℚ) / 576460752303423488, (37751339 : ℚ) / 1152921504606846976⟩]]

def state23 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q1.state23, box23⟩

end ABCFlow.N0ReturnTangent.Q1
