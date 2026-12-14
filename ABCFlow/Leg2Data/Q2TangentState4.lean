/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2State4
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def box4 : Fin 2 → JetChecker.Box := ![![⟨(-30697 : ℚ) / 1152921504606846976, (30695 : ℚ) / 1152921504606846976⟩, ⟨(-25539 : ℚ) / 1152921504606846976, (12769 : ℚ) / 576460752303423488⟩, ⟨(-24593 : ℚ) / 1152921504606846976, (12297 : ℚ) / 576460752303423488⟩], ![⟨(-7430183 : ℚ) / 1152921504606846976, (7430183 : ℚ) / 1152921504606846976⟩, ⟨(-3105319 : ℚ) / 576460752303423488, (1552659 : ℚ) / 288230376151711744⟩, ⟨(-5984549 : ℚ) / 1152921504606846976, (2992275 : ℚ) / 576460752303423488⟩]]

def state4 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q2.state4, box4⟩

end ABCFlow.Leg2Tangent.Q2
