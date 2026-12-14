/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0State128
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def box128 : Fin 2 → JetChecker.Box := ![![⟨(-5712433059731 : ℚ) / 1152921504606846976, (2856216529863 : ℚ) / 576460752303423488⟩, ⟨(-183823878341 : ℚ) / 288230376151711744, (367647756671 : ℚ) / 576460752303423488⟩, ⟨(-199619301123 : ℚ) / 1152921504606846976, (199619301113 : ℚ) / 1152921504606846976⟩], ![⟨(-18491054960329 : ℚ) / 576460752303423488, (4622763740131 : ℚ) / 144115188075855872⟩, ⟨(-4666425701071 : ℚ) / 1152921504606846976, (4666425701093 : ℚ) / 1152921504606846976⟩, ⟨(-1246379255095 : ℚ) / 1152921504606846976, (1246379255101 : ℚ) / 1152921504606846976⟩]]

def state128 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q0.state128, box128⟩

end ABCFlow.N0ReturnTangent.Q0
