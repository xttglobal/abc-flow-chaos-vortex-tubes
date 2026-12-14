/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0State117
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def box117 : Fin 2 → JetChecker.Box := ![![⟨(-68248035637 : ℚ) / 72057594037927936, (1091968569929 : ℚ) / 1152921504606846976⟩, ⟨(-383145090695 : ℚ) / 576460752303423488, (383145090695 : ℚ) / 576460752303423488⟩, ⟨(-159200856547 : ℚ) / 576460752303423488, (318401713103 : ℚ) / 1152921504606846976⟩], ![⟨(-3890874532311 : ℚ) / 576460752303423488, (1945437266201 : ℚ) / 288230376151711744⟩, ⟨(-1322824577147 : ℚ) / 288230376151711744, (5291298308597 : ℚ) / 1152921504606846976⟩, ⟨(-2159804414787 : ℚ) / 1152921504606846976, (539951103703 : ℚ) / 288230376151711744⟩]]

def state117 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q0.state117, box117⟩

end ABCFlow.Leg2Tangent.Q0
