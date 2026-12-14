/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State180
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box180 : Fin 2 → JetChecker.Box := ![![⟨(-7031451155489 : ℚ) / 1152921504606846976, (878931394811 : ℚ) / 144115188075855872⟩, ⟨(-330073142717 : ℚ) / 144115188075855872, (660146285457 : ℚ) / 288230376151711744⟩, ⟨(-1148248835407 : ℚ) / 576460752303423488, (574124417689 : ℚ) / 288230376151711744⟩], ![⟨(-39850613406729 : ℚ) / 1152921504606846976, (19925306704249 : ℚ) / 576460752303423488⟩, ⟨(-13244984889593 : ℚ) / 1152921504606846976, (13244984889631 : ℚ) / 1152921504606846976⟩, ⟨(-2825020769363 : ℚ) / 288230376151711744, (5650041538721 : ℚ) / 576460752303423488⟩]]

def state180 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state180, box180⟩

end ABCFlow.Leg6Tangent.Q2
