/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3State97
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def box97 : Fin 2 → JetChecker.Box := ![![⟨(-1034324773649 : ℚ) / 1152921504606846976, (1034324772475 : ℚ) / 1152921504606846976⟩, ⟨(-121385961151 : ℚ) / 1152921504606846976, (121385961157 : ℚ) / 1152921504606846976⟩, ⟨(-88954380843 : ℚ) / 1152921504606846976, (88954380843 : ℚ) / 1152921504606846976⟩], ![⟨(-4084602300467 : ℚ) / 576460752303423488, (8169204605151 : ℚ) / 1152921504606846976⟩, ⟨(-224166789671 : ℚ) / 288230376151711744, (448333579335 : ℚ) / 576460752303423488⟩, ⟨(-322559827405 : ℚ) / 576460752303423488, (80639956853 : ℚ) / 144115188075855872⟩]]

def state97 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q3.state97, box97⟩

end ABCFlow.Leg7Tangent.Q3
