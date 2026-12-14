/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0State81
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def box81 : Fin 2 → JetChecker.Box := ![![⟨(-32736171785 : ℚ) / 288230376151711744, (130944686073 : ℚ) / 1152921504606846976⟩, ⟨(-29437802975 : ℚ) / 576460752303423488, (29437802971 : ℚ) / 576460752303423488⟩, ⟨(-89801391841 : ℚ) / 1152921504606846976, (22450347959 : ℚ) / 288230376151711744⟩], ![⟨(-1053369083277 : ℚ) / 1152921504606846976, (1053369083335 : ℚ) / 1152921504606846976⟩, ⟨(-449519136017 : ℚ) / 1152921504606846976, (449519136017 : ℚ) / 1152921504606846976⟩, ⟨(-341996153539 : ℚ) / 576460752303423488, (683992307093 : ℚ) / 1152921504606846976⟩]]

def state81 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q0.state81, box81⟩

end ABCFlow.Leg7Tangent.Q0
