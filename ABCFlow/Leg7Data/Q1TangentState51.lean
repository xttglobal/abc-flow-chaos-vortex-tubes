/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1State51
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def box51 : Fin 2 → JetChecker.Box := ![![⟨(-73855225 : ℚ) / 144115188075855872, (590840453 : ℚ) / 1152921504606846976⟩, ⟨(-34643915 : ℚ) / 288230376151711744, (138575637 : ℚ) / 1152921504606846976⟩, ⟨(-60446251 : ℚ) / 576460752303423488, (60446251 : ℚ) / 576460752303423488⟩], ![⟨(-11271219007 : ℚ) / 288230376151711744, (22542438083 : ℚ) / 576460752303423488⟩, ⟨(-2899231929 : ℚ) / 1152921504606846976, (1449615965 : ℚ) / 576460752303423488⟩, ⟨(-1860872677 : ℚ) / 1152921504606846976, (1860872677 : ℚ) / 1152921504606846976⟩]]

def state51 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q1.state51, box51⟩

end ABCFlow.Leg7Tangent.Q1
