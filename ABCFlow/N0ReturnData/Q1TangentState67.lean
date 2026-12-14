/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1State67
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def box67 : Fin 2 → JetChecker.Box := ![![⟨(-13146516971 : ℚ) / 1152921504606846976, (6573258861 : ℚ) / 576460752303423488⟩, ⟨(-14972547243 : ℚ) / 1152921504606846976, (14972547251 : ℚ) / 1152921504606846976⟩, ⟨(-3408354863 : ℚ) / 288230376151711744, (6816709725 : ℚ) / 576460752303423488⟩], ![⟨(-195568042873 : ℚ) / 1152921504606846976, (195568043861 : ℚ) / 1152921504606846976⟩, ⟨(-118715202051 : ℚ) / 1152921504606846976, (14839400257 : ℚ) / 144115188075855872⟩, ⟨(-53737282435 : ℚ) / 576460752303423488, (13434320609 : ℚ) / 144115188075855872⟩]]

def state67 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q1.state67, box67⟩

end ABCFlow.N0ReturnTangent.Q1
