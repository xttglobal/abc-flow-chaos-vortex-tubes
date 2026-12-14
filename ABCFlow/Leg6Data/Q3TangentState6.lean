/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State6
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box6 : Fin 2 → JetChecker.Box := ![![⟨(-24781 : ℚ) / 576460752303423488, (49561 : ℚ) / 1152921504606846976⟩, ⟨(-375 : ℚ) / 9007199254740992, (24001 : ℚ) / 576460752303423488⟩, ⟨(-7549 : ℚ) / 288230376151711744, (30195 : ℚ) / 1152921504606846976⟩], ![⟨(-230171 : ℚ) / 576460752303423488, (57543 : ℚ) / 144115188075855872⟩, ⟨(-446565 : ℚ) / 1152921504606846976, (446565 : ℚ) / 1152921504606846976⟩, ⟨(-71399 : ℚ) / 288230376151711744, (142797 : ℚ) / 576460752303423488⟩]]

def state6 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state6, box6⟩

end ABCFlow.Leg6Tangent.Q3
