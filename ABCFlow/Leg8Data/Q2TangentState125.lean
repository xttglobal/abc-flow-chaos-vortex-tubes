/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2State125
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def box125 : Fin 2 → JetChecker.Box := ![![⟨(-1349813608213 : ℚ) / 288230376151711744, (5399254431565 : ℚ) / 1152921504606846976⟩, ⟨(-956923750541 : ℚ) / 1152921504606846976, (956923750537 : ℚ) / 1152921504606846976⟩, ⟨(-145356819107 : ℚ) / 576460752303423488, (145356819105 : ℚ) / 576460752303423488⟩], ![⟨(-16359001684945 : ℚ) / 576460752303423488, (8179500842355 : ℚ) / 288230376151711744⟩, ⟨(-5688885280013 : ℚ) / 1152921504606846976, (711110660001 : ℚ) / 144115188075855872⟩, ⟨(-1701438365131 : ℚ) / 1152921504606846976, (1701438365125 : ℚ) / 1152921504606846976⟩]]

def state125 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q2.state125, box125⟩

end ABCFlow.Leg8Tangent.Q2
