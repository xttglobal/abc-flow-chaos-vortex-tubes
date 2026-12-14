/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2State38
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def box38 : Fin 2 → JetChecker.Box := ![![⟨(-13332187 : ℚ) / 576460752303423488, (13332145 : ℚ) / 576460752303423488⟩, ⟨(-1072087 : ℚ) / 144115188075855872, (268021 : ℚ) / 36028797018963968⟩, ⟨(-2003605 : ℚ) / 576460752303423488, (4007211 : ℚ) / 1152921504606846976⟩], ![⟨(-4555700171 : ℚ) / 1152921504606846976, (569462523 : ℚ) / 144115188075855872⟩, ⟨(-1076144161 : ℚ) / 1152921504606846976, (1076144153 : ℚ) / 1152921504606846976⟩, ⟨(-152364311 : ℚ) / 576460752303423488, (304728623 : ℚ) / 1152921504606846976⟩]]

def state38 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q2.state38, box38⟩

end ABCFlow.Leg3Tangent.Q2
