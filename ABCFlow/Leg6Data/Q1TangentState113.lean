/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State113
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box113 : Fin 2 → JetChecker.Box := ![![⟨(-275718051437 : ℚ) / 1152921504606846976, (275718053407 : ℚ) / 1152921504606846976⟩, ⟨(-26392370161 : ℚ) / 1152921504606846976, (6598092595 : ℚ) / 288230376151711744⟩, ⟨(-546112485 : ℚ) / 576460752303423488, (1092224969 : ℚ) / 1152921504606846976⟩], ![⟨(-4478183874685 : ℚ) / 1152921504606846976, (559772984091 : ℚ) / 144115188075855872⟩, ⟨(-412248897527 : ℚ) / 1152921504606846976, (206124448691 : ℚ) / 576460752303423488⟩, ⟨(-1134494051 : ℚ) / 144115188075855872, (4537976203 : ℚ) / 576460752303423488⟩]]

def state113 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state113, box113⟩

end ABCFlow.Leg6Tangent.Q1
