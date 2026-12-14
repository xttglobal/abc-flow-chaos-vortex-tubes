/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1State81
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def box81 : Fin 2 → JetChecker.Box := ![![⟨(-32884893755 : ℚ) / 288230376151711744, (65769786627 : ℚ) / 576460752303423488⟩, ⟨(-59128740257 : ℚ) / 1152921504606846976, (29564370123 : ℚ) / 576460752303423488⟩, ⟨(-90286413603 : ℚ) / 1152921504606846976, (45143206797 : ℚ) / 576460752303423488⟩], ![⟨(-1059405791403 : ℚ) / 1152921504606846976, (529702895795 : ℚ) / 576460752303423488⟩, ⟨(-28255570383 : ℚ) / 72057594037927936, (452089126129 : ℚ) / 1152921504606846976⟩, ⟨(-688660595967 : ℚ) / 1152921504606846976, (688660595975 : ℚ) / 1152921504606846976⟩]]

def state81 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q1.state81, box81⟩

end ABCFlow.Leg7Tangent.Q1
