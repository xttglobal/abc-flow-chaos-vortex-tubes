/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3State37
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def box37 : Fin 2 → JetChecker.Box := ![![⟨(-6364069 : ℚ) / 288230376151711744, (25456259 : ℚ) / 1152921504606846976⟩, ⟨(-10094271 : ℚ) / 1152921504606846976, (10094263 : ℚ) / 1152921504606846976⟩, ⟨(-2052783 : ℚ) / 576460752303423488, (4105567 : ℚ) / 1152921504606846976⟩], ![⟨(-3902168433 : ℚ) / 1152921504606846976, (975542125 : ℚ) / 288230376151711744⟩, ⟨(-155444997 : ℚ) / 144115188075855872, (155444999 : ℚ) / 144115188075855872⟩, ⟨(-327700807 : ℚ) / 1152921504606846976, (40962601 : ℚ) / 144115188075855872⟩]]

def state37 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q3.state37, box37⟩

end ABCFlow.Leg7Tangent.Q3
