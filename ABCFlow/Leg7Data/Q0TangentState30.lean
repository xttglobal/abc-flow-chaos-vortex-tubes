/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0State30
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def box30 : Fin 2 → JetChecker.Box := ![![⟨(-4805929 : ℚ) / 1152921504606846976, (2402955 : ℚ) / 576460752303423488⟩, ⟨(-1708661 : ℚ) / 576460752303423488, (3417285 : ℚ) / 1152921504606846976⟩, ⟨(-210849 : ℚ) / 288230376151711744, (843395 : ℚ) / 1152921504606846976⟩], ![⟨(-119074747 : ℚ) / 144115188075855872, (238149493 : ℚ) / 288230376151711744⟩, ⟨(-649195973 : ℚ) / 1152921504606846976, (649195981 : ℚ) / 1152921504606846976⟩, ⟨(-126024135 : ℚ) / 1152921504606846976, (126024135 : ℚ) / 1152921504606846976⟩]]

def state30 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q0.state30, box30⟩

end ABCFlow.Leg7Tangent.Q0
