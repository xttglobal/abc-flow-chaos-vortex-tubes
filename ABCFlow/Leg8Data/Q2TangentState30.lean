/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2State30
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def box30 : Fin 2 → JetChecker.Box := ![![⟨(-2492313 : ℚ) / 576460752303423488, (1246153 : ℚ) / 288230376151711744⟩, ⟨(-1705045 : ℚ) / 576460752303423488, (3410075 : ℚ) / 1152921504606846976⟩, ⟨(-845099 : ℚ) / 1152921504606846976, (422549 : ℚ) / 576460752303423488⟩], ![⟨(-940389765 : ℚ) / 1152921504606846976, (940389769 : ℚ) / 1152921504606846976⟩, ⟨(-38157581 : ℚ) / 72057594037927936, (610521275 : ℚ) / 1152921504606846976⟩, ⟨(-57362033 : ℚ) / 576460752303423488, (114724067 : ℚ) / 1152921504606846976⟩]]

def state30 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q2.state30, box30⟩

end ABCFlow.Leg8Tangent.Q2
