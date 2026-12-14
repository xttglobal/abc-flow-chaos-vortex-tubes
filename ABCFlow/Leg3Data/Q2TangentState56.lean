/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2State56
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def box56 : Fin 2 → JetChecker.Box := ![![⟨(-1654184259 : ℚ) / 1152921504606846976, (1654182841 : ℚ) / 1152921504606846976⟩, ⟨(-630472519 : ℚ) / 1152921504606846976, (315236255 : ℚ) / 576460752303423488⟩, ⟨(-511465717 : ℚ) / 1152921504606846976, (511465717 : ℚ) / 1152921504606846976⟩], ![⟨(-95999911499 : ℚ) / 1152921504606846976, (11999988959 : ℚ) / 144115188075855872⟩, ⟨(-8055343669 : ℚ) / 1152921504606846976, (4027671831 : ℚ) / 576460752303423488⟩, ⟨(-6084217879 : ℚ) / 1152921504606846976, (760527235 : ℚ) / 144115188075855872⟩]]

def state56 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q2.state56, box56⟩

end ABCFlow.Leg3Tangent.Q2
