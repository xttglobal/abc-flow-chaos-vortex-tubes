/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0State51
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def box51 : Fin 2 → JetChecker.Box := ![![⟨(-69775929 : ℚ) / 144115188075855872, (279103699 : ℚ) / 576460752303423488⟩, ⟨(-137296467 : ℚ) / 1152921504606846976, (68648233 : ℚ) / 576460752303423488⟩, ⟨(-29995317 : ℚ) / 288230376151711744, (119981269 : ℚ) / 1152921504606846976⟩], ![⟨(-42457275153 : ℚ) / 1152921504606846976, (21228637661 : ℚ) / 576460752303423488⟩, ⟨(-2540778029 : ℚ) / 1152921504606846976, (1270389017 : ℚ) / 576460752303423488⟩, ⟨(-846496143 : ℚ) / 576460752303423488, (846496143 : ℚ) / 576460752303423488⟩]]

def state51 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q0.state51, box51⟩

end ABCFlow.N0ReturnTangent.Q0
