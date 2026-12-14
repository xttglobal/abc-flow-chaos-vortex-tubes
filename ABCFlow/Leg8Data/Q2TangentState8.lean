/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2State8
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def box8 : Fin 2 → JetChecker.Box := ![![⟨(-18853 : ℚ) / 288230376151711744, (75411 : ℚ) / 1152921504606846976⟩, ⟨(-75249 : ℚ) / 1152921504606846976, (4703 : ℚ) / 72057594037927936⟩, ⟨(-27071 : ℚ) / 576460752303423488, (54141 : ℚ) / 1152921504606846976⟩], ![⟨(-16408363 : ℚ) / 1152921504606846976, (8204183 : ℚ) / 576460752303423488⟩, ⟨(-16459219 : ℚ) / 1152921504606846976, (16459215 : ℚ) / 1152921504606846976⟩, ⟨(-11865421 : ℚ) / 1152921504606846976, (11865423 : ℚ) / 1152921504606846976⟩]]

def state8 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q2.state8, box8⟩

end ABCFlow.Leg8Tangent.Q2
