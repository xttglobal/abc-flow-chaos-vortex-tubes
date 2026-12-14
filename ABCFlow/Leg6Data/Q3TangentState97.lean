/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State97
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box97 : Fin 2 → JetChecker.Box := ![![⟨(-7675793735 : ℚ) / 576460752303423488, (15351587319 : ℚ) / 1152921504606846976⟩, ⟨(-4240825675 : ℚ) / 288230376151711744, (4240825673 : ℚ) / 288230376151711744⟩, ⟨(-17962971 : ℚ) / 72057594037927936, (287407535 : ℚ) / 1152921504606846976⟩], ![⟨(-66564233187 : ℚ) / 288230376151711744, (266256932767 : ℚ) / 1152921504606846976⟩, ⟨(-67791705481 : ℚ) / 288230376151711744, (271166821899 : ℚ) / 1152921504606846976⟩, ⟨(-284150109 : ℚ) / 72057594037927936, (2273200873 : ℚ) / 576460752303423488⟩]]

def state97 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state97, box97⟩

end ABCFlow.Leg6Tangent.Q3
