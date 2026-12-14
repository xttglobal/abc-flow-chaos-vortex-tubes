/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1State6
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def box6 : Fin 2 → JetChecker.Box := ![![⟨(-40251 : ℚ) / 1152921504606846976, (40249 : ℚ) / 1152921504606846976⟩, ⟨(-31591 : ℚ) / 1152921504606846976, (31591 : ℚ) / 1152921504606846976⟩, ⟨(-2127 : ℚ) / 72057594037927936, (17017 : ℚ) / 576460752303423488⟩], ![⟨(-2826633 : ℚ) / 288230376151711744, (2826633 : ℚ) / 288230376151711744⟩, ⟨(-557777 : ℚ) / 72057594037927936, (4462215 : ℚ) / 576460752303423488⟩, ⟨(-9626173 : ℚ) / 1152921504606846976, (9626171 : ℚ) / 1152921504606846976⟩]]

def state6 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q1.state6, box6⟩

end ABCFlow.Leg4Tangent.Q1
