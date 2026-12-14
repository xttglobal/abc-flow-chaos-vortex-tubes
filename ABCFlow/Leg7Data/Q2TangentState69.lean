/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2State69
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def box69 : Fin 2 → JetChecker.Box := ![![⟨(-9846075009 : ℚ) / 576460752303423488, (9846076131 : ℚ) / 576460752303423488⟩, ⟨(-6183260313 : ℚ) / 288230376151711744, (12366520631 : ℚ) / 576460752303423488⟩, ⟨(-5650882585 : ℚ) / 288230376151711744, (22603530343 : ℚ) / 1152921504606846976⟩], ![⟨(-259250586509 : ℚ) / 1152921504606846976, (259250588833 : ℚ) / 1152921504606846976⟩, ⟨(-192473384505 : ℚ) / 1152921504606846976, (48118346129 : ℚ) / 288230376151711744⟩, ⟨(-10928801983 : ℚ) / 72057594037927936, (43715207933 : ℚ) / 288230376151711744⟩]]

def state69 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q2.state69, box69⟩

end ABCFlow.Leg7Tangent.Q2
