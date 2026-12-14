/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State74
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box74 : Fin 2 → JetChecker.Box := ![![⟨(-2309092877 : ℚ) / 1152921504606846976, (1154546407 : ℚ) / 576460752303423488⟩, ⟨(-196981583 : ℚ) / 288230376151711744, (196981583 : ℚ) / 288230376151711744⟩, ⟨(-793975297 : ℚ) / 1152921504606846976, (793975283 : ℚ) / 1152921504606846976⟩], ![⟨(-58497929267 : ℚ) / 1152921504606846976, (29248964629 : ℚ) / 576460752303423488⟩, ⟨(-12596589891 : ℚ) / 1152921504606846976, (196821717 : ℚ) / 18014398509481984⟩, ⟨(-12721079121 : ℚ) / 1152921504606846976, (1590134889 : ℚ) / 144115188075855872⟩]]

def state74 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state74, box74⟩

end ABCFlow.Leg6Tangent.Q2
