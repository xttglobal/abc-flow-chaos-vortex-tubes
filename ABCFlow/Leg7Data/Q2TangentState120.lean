/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2State120
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def box120 : Fin 2 → JetChecker.Box := ![![⟨(-2733181867003 : ℚ) / 1152921504606846976, (1366590934239 : ℚ) / 576460752303423488⟩, ⟨(-1440127190377 : ℚ) / 1152921504606846976, (360031797593 : ℚ) / 288230376151711744⟩, ⟨(-143436750081 : ℚ) / 288230376151711744, (573747000321 : ℚ) / 1152921504606846976⟩], ![⟨(-4393831024083 : ℚ) / 288230376151711744, (8787662048895 : ℚ) / 576460752303423488⟩, ⟨(-1132077908527 : ℚ) / 144115188075855872, (4528311634137 : ℚ) / 576460752303423488⟩, ⟨(-3550952702685 : ℚ) / 1152921504606846976, (3550952702737 : ℚ) / 1152921504606846976⟩]]

def state120 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q2.state120, box120⟩

end ABCFlow.Leg7Tangent.Q2
