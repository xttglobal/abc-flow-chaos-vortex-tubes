/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3State72
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def box72 : Fin 2 → JetChecker.Box := ![![⟨(-24200486217 : ℚ) / 1152921504606846976, (1512530401 : ℚ) / 72057594037927936⟩, ⟨(-36748430437 : ℚ) / 1152921504606846976, (18374215223 : ℚ) / 576460752303423488⟩, ⟨(-1771433441 : ℚ) / 72057594037927936, (28342935055 : ℚ) / 1152921504606846976⟩], ![⟨(-57332483725 : ℚ) / 288230376151711744, (229329935209 : ℚ) / 1152921504606846976⟩, ⟨(-16791548821 : ℚ) / 72057594037927936, (33583097643 : ℚ) / 144115188075855872⟩, ⟨(-205904576791 : ℚ) / 1152921504606846976, (205904576795 : ℚ) / 1152921504606846976⟩]]

def state72 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q3.state72, box72⟩

end ABCFlow.Leg8Tangent.Q3
