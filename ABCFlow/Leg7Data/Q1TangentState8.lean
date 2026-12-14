/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1State8
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def box8 : Fin 2 → JetChecker.Box := ![![⟨(-71601 : ℚ) / 1152921504606846976, (71599 : ℚ) / 1152921504606846976⟩, ⟨(-71827 : ℚ) / 1152921504606846976, (71825 : ℚ) / 1152921504606846976⟩, ⟨(-51289 : ℚ) / 1152921504606846976, (6411 : ℚ) / 144115188075855872⟩], ![⟨(-252421 : ℚ) / 18014398509481984, (16154943 : ℚ) / 1152921504606846976⟩, ⟨(-16277203 : ℚ) / 1152921504606846976, (8138601 : ℚ) / 576460752303423488⟩, ⟨(-11642883 : ℚ) / 1152921504606846976, (5821441 : ℚ) / 576460752303423488⟩]]

def state8 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q1.state8, box8⟩

end ABCFlow.Leg7Tangent.Q1
