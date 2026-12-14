/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2State121
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def box121 : Fin 2 → JetChecker.Box := ![![⟨(-2116756580631 : ℚ) / 1152921504606846976, (132297286217 : ℚ) / 72057594037927936⟩, ⟨(-803771648343 : ℚ) / 1152921504606846976, (803771648339 : ℚ) / 1152921504606846976⟩, ⟨(-137602899299 : ℚ) / 576460752303423488, (275205798601 : ℚ) / 1152921504606846976⟩], ![⟨(-1992074400167 : ℚ) / 144115188075855872, (15936595201481 : ℚ) / 1152921504606846976⟩, ⟨(-92606988147 : ℚ) / 18014398509481984, (5926847241403 : ℚ) / 1152921504606846976⟩, ⟨(-998374057869 : ℚ) / 576460752303423488, (1996748115737 : ℚ) / 1152921504606846976⟩]]

def state121 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q2.state121, box121⟩

end ABCFlow.Leg3Tangent.Q2
