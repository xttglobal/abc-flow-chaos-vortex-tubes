/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2State30
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def box30 : Fin 2 → JetChecker.Box := ![![⟨(-584557 : ℚ) / 144115188075855872, (4676433 : ℚ) / 1152921504606846976⟩, ⟨(-199069 : ℚ) / 72057594037927936, (796271 : ℚ) / 288230376151711744⟩, ⟨(-789703 : ℚ) / 1152921504606846976, (789703 : ℚ) / 1152921504606846976⟩], ![⟨(-938034157 : ℚ) / 1152921504606846976, (938034167 : ℚ) / 1152921504606846976⟩, ⟨(-605669447 : ℚ) / 1152921504606846976, (302834725 : ℚ) / 576460752303423488⟩, ⟨(-113441925 : ℚ) / 1152921504606846976, (56720963 : ℚ) / 576460752303423488⟩]]

def state30 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q2.state30, box30⟩

end ABCFlow.N0ReturnTangent.Q2
