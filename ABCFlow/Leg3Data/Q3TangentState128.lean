/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3State128
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def box128 : Fin 2 → JetChecker.Box := ![![⟨(-2308654950161 : ℚ) / 576460752303423488, (4617309901429 : ℚ) / 1152921504606846976⟩, ⟨(-74453537451 : ℚ) / 144115188075855872, (297814149787 : ℚ) / 576460752303423488⟩, ⟨(-5066674181 : ℚ) / 36028797018963968, (162133573777 : ℚ) / 1152921504606846976⟩], ![⟨(-8682136849685 : ℚ) / 288230376151711744, (34728547396707 : ℚ) / 1152921504606846976⟩, ⟨(-548676442573 : ℚ) / 144115188075855872, (548676442567 : ℚ) / 144115188075855872⟩, ⟨(-1175348242277 : ℚ) / 1152921504606846976, (293837060563 : ℚ) / 288230376151711744⟩]]

def state128 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q3.state128, box128⟩

end ABCFlow.Leg3Tangent.Q3
