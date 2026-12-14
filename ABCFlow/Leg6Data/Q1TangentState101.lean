/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State101
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box101 : Fin 2 → JetChecker.Box := ![![⟨(-4305427267 : ℚ) / 144115188075855872, (34443418335 : ℚ) / 1152921504606846976⟩, ⟨(-7569995049 : ℚ) / 288230376151711744, (30279980459 : ℚ) / 1152921504606846976⟩, ⟨(-253242169 : ℚ) / 1152921504606846976, (31655271 : ℚ) / 144115188075855872⟩], ![⟨(-143493726411 : ℚ) / 288230376151711744, (573974905349 : ℚ) / 1152921504606846976⟩, ⟨(-241816720043 : ℚ) / 576460752303423488, (483633439911 : ℚ) / 1152921504606846976⟩, ⟨(-1897377181 : ℚ) / 576460752303423488, (1897377181 : ℚ) / 576460752303423488⟩]]

def state101 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state101, box101⟩

end ABCFlow.Leg6Tangent.Q1
