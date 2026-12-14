/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0State41
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def box41 : Fin 2 → JetChecker.Box := ![![⟨(-15847387 : ℚ) / 288230376151711744, (7923673 : ℚ) / 144115188075855872⟩, ⟨(-17769141 : ℚ) / 1152921504606846976, (1110569 : ℚ) / 72057594037927936⟩, ⟨(-4911065 : ℚ) / 576460752303423488, (9822129 : ℚ) / 1152921504606846976⟩], ![⟨(-8121915771 : ℚ) / 1152921504606846976, (4060957889 : ℚ) / 576460752303423488⟩, ⟨(-372381127 : ℚ) / 288230376151711744, (46547641 : ℚ) / 36028797018963968⟩, ⟨(-249816755 : ℚ) / 576460752303423488, (249816755 : ℚ) / 576460752303423488⟩]]

def state41 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q0.state41, box41⟩

end ABCFlow.Leg7Tangent.Q0
