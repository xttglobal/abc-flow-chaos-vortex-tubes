/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1State47
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def box47 : Fin 2 → JetChecker.Box := ![![⟨(-189823039 : ℚ) / 1152921504606846976, (94911643 : ℚ) / 576460752303423488⟩, ⟨(-19362959 : ℚ) / 576460752303423488, (19362959 : ℚ) / 576460752303423488⟩, ⟨(-3938851 : ℚ) / 144115188075855872, (3938851 : ℚ) / 144115188075855872⟩], ![⟨(-21443953579 : ℚ) / 1152921504606846976, (2680494229 : ℚ) / 144115188075855872⟩, ⟨(-387753263 : ℚ) / 288230376151711744, (1551013059 : ℚ) / 1152921504606846976⟩, ⟨(-793916545 : ℚ) / 1152921504606846976, (396958273 : ℚ) / 576460752303423488⟩]]

def state47 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q1.state47, box47⟩

end ABCFlow.Leg3Tangent.Q1
