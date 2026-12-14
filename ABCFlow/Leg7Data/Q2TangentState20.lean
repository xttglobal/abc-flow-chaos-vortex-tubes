/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2State20
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def box20 : Fin 2 → JetChecker.Box := ![![⟨(-88083 : ℚ) / 144115188075855872, (352335 : ℚ) / 576460752303423488⟩, ⟨(-282443 : ℚ) / 576460752303423488, (17653 : ℚ) / 36028797018963968⟩, ⟨(-125199 : ℚ) / 1152921504606846976, (125199 : ℚ) / 1152921504606846976⟩], ![⟨(-79289257 : ℚ) / 576460752303423488, (79289259 : ℚ) / 576460752303423488⟩, ⟨(-15897049 : ℚ) / 144115188075855872, (63588199 : ℚ) / 576460752303423488⟩, ⟨(-6812317 : ℚ) / 288230376151711744, (27249267 : ℚ) / 1152921504606846976⟩]]

def state20 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q2.state20, box20⟩

end ABCFlow.Leg7Tangent.Q2
