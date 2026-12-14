/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State143
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box143 : Fin 2 → JetChecker.Box := ![![⟨(-466543996827 : ℚ) / 576460752303423488, (233271999249 : ℚ) / 288230376151711744⟩, ⟨(-235076459751 : ℚ) / 1152921504606846976, (58769114969 : ℚ) / 288230376151711744⟩, ⟨(-206953081347 : ℚ) / 1152921504606846976, (51738270335 : ℚ) / 288230376151711744⟩], ![⟨(-1271071511867 : ℚ) / 144115188075855872, (5084286048479 : ℚ) / 576460752303423488⟩, ⟨(-197685038473 : ℚ) / 144115188075855872, (1581480307857 : ℚ) / 1152921504606846976⟩, ⟨(-1301663319463 : ℚ) / 1152921504606846976, (650831659731 : ℚ) / 576460752303423488⟩]]

def state143 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state143, box143⟩

end ABCFlow.Leg6Tangent.Q2
