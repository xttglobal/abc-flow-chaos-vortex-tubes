/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2State49
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def box49 : Fin 2 → JetChecker.Box := ![![⟨(-11612875 : ℚ) / 36028797018963968, (371612635 : ℚ) / 1152921504606846976⟩, ⟨(-40039847 : ℚ) / 576460752303423488, (20019929 : ℚ) / 288230376151711744⟩, ⟨(-67394515 : ℚ) / 1152921504606846976, (33697257 : ℚ) / 576460752303423488⟩], ![⟨(-32084163085 : ℚ) / 1152921504606846976, (16042081871 : ℚ) / 576460752303423488⟩, ⟨(-2282813275 : ℚ) / 1152921504606846976, (570703323 : ℚ) / 288230376151711744⟩, ⟨(-1293441887 : ℚ) / 1152921504606846976, (1293441887 : ℚ) / 1152921504606846976⟩]]

def state49 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q2.state49, box49⟩

end ABCFlow.Leg7Tangent.Q2
