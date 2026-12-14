/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2State62
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def box62 : Fin 2 → JetChecker.Box := ![![⟨(-3280775965 : ℚ) / 576460752303423488, (6561549681 : ℚ) / 1152921504606846976⟩, ⟨(-3815091103 : ℚ) / 1152921504606846976, (3815091097 : ℚ) / 1152921504606846976⟩, ⟨(-4481721267 : ℚ) / 1152921504606846976, (1120430317 : ℚ) / 288230376151711744⟩], ![⟨(-47811701137 : ℚ) / 288230376151711744, (191246804823 : ℚ) / 1152921504606846976⟩, ⟨(-38663426499 : ℚ) / 1152921504606846976, (604116039 : ℚ) / 18014398509481984⟩, ⟨(-44770439217 : ℚ) / 1152921504606846976, (22385219609 : ℚ) / 576460752303423488⟩]]

def state62 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q2.state62, box62⟩

end ABCFlow.Leg3Tangent.Q2
