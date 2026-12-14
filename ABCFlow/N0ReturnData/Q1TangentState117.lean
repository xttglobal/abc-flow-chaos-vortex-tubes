/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1State117
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def box117 : Fin 2 → JetChecker.Box := ![![⟨(-1252999089229 : ℚ) / 1152921504606846976, (626499544831 : ℚ) / 576460752303423488⟩, ⟨(-439920812089 : ℚ) / 576460752303423488, (27495050755 : ℚ) / 36028797018963968⟩, ⟨(-22889528731 : ℚ) / 72057594037927936, (45779057459 : ℚ) / 144115188075855872⟩], ![⟨(-8251670097973 : ℚ) / 1152921504606846976, (515729381157 : ℚ) / 72057594037927936⟩, ⟨(-5617640193921 : ℚ) / 1152921504606846976, (2808820096971 : ℚ) / 576460752303423488⟩, ⟨(-2297452305347 : ℚ) / 1152921504606846976, (574363076343 : ℚ) / 288230376151711744⟩]]

def state117 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q1.state117, box117⟩

end ABCFlow.N0ReturnTangent.Q1
