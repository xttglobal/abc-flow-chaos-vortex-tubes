/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1State51
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def box51 : Fin 2 → JetChecker.Box := ![![⟨(-558437647 : ℚ) / 1152921504606846976, (558437963 : ℚ) / 1152921504606846976⟩, ⟨(-137321731 : ℚ) / 1152921504606846976, (137321737 : ℚ) / 1152921504606846976⟩, ⟨(-60005739 : ℚ) / 576460752303423488, (120011477 : ℚ) / 1152921504606846976⟩], ![⟨(-5309856927 : ℚ) / 144115188075855872, (5309856979 : ℚ) / 144115188075855872⟩, ⟨(-1272039569 : ℚ) / 576460752303423488, (2544079143 : ℚ) / 1152921504606846976⟩, ⟨(-1695045067 : ℚ) / 1152921504606846976, (423761267 : ℚ) / 288230376151711744⟩]]

def state51 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q1.state51, box51⟩

end ABCFlow.N0ReturnTangent.Q1
