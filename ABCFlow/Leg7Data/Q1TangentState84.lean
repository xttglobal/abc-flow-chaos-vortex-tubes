/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1State84
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def box84 : Fin 2 → JetChecker.Box := ![![⟨(-223301454201 : ℚ) / 1152921504606846976, (111650725831 : ℚ) / 576460752303423488⟩, ⟨(-1427007411 : ℚ) / 18014398509481984, (22832118575 : ℚ) / 288230376151711744⟩, ⟨(-23185105277 : ℚ) / 288230376151711744, (92740421097 : ℚ) / 1152921504606846976⟩], ![⟨(-891695521215 : ℚ) / 576460752303423488, (891695521351 : ℚ) / 576460752303423488⟩, ⟨(-697044748379 : ℚ) / 1152921504606846976, (87130593547 : ℚ) / 144115188075855872⟩, ⟨(-176734139817 : ℚ) / 288230376151711744, (706936559277 : ℚ) / 1152921504606846976⟩]]

def state84 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q1.state84, box84⟩

end ABCFlow.Leg7Tangent.Q1
