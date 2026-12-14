/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1State59
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def box59 : Fin 2 → JetChecker.Box := ![![⟨(-432299413 : ℚ) / 144115188075855872, (3458396661 : ℚ) / 1152921504606846976⟩, ⟨(-1662269125 : ℚ) / 1152921504606846976, (1662269125 : ℚ) / 1152921504606846976⟩, ⟨(-1550957785 : ℚ) / 1152921504606846976, (775478893 : ℚ) / 576460752303423488⟩], ![⟨(-18199642825 : ℚ) / 144115188075855872, (18199642999 : ℚ) / 144115188075855872⟩, ⟨(-4691332993 : ℚ) / 288230376151711744, (18765331975 : ℚ) / 1152921504606846976⟩, ⟨(-8543399789 : ℚ) / 576460752303423488, (17086799575 : ℚ) / 1152921504606846976⟩]]

def state59 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q1.state59, box59⟩

end ABCFlow.Leg3Tangent.Q1
