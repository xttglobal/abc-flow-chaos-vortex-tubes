/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3State3
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def box3 : Fin 2 → JetChecker.Box := ![![⟨(-4851 : ℚ) / 288230376151711744, (19405 : ℚ) / 1152921504606846976⟩, ⟨(-2195 : ℚ) / 144115188075855872, (2195 : ℚ) / 144115188075855872⟩, ⟨(-7931 : ℚ) / 576460752303423488, (15861 : ℚ) / 1152921504606846976⟩], ![⟨(-2495303 : ℚ) / 576460752303423488, (4990605 : ℚ) / 1152921504606846976⟩, ⟨(-4531285 : ℚ) / 1152921504606846976, (1132821 : ℚ) / 288230376151711744⟩, ⟨(-2047253 : ℚ) / 576460752303423488, (2047253 : ℚ) / 576460752303423488⟩]]

def state3 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q3.state3, box3⟩

end ABCFlow.Leg3Tangent.Q3
