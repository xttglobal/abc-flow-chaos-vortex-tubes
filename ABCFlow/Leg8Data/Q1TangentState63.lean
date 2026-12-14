/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1State63
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def box63 : Fin 2 → JetChecker.Box := ![![⟨(-10600209683 : ℚ) / 1152921504606846976, (10600209869 : ℚ) / 1152921504606846976⟩, ⟨(-1907415105 : ℚ) / 288230376151711744, (1907415105 : ℚ) / 288230376151711744⟩, ⟨(-4041414559 : ℚ) / 576460752303423488, (126294205 : ℚ) / 18014398509481984⟩], ![⟨(-209710922143 : ℚ) / 1152921504606846976, (209710923413 : ℚ) / 1152921504606846976⟩, ⟨(-30113431851 : ℚ) / 576460752303423488, (60226863705 : ℚ) / 1152921504606846976⟩, ⟨(-63179020963 : ℚ) / 1152921504606846976, (31589510483 : ℚ) / 576460752303423488⟩]]

def state63 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q1.state63, box63⟩

end ABCFlow.Leg8Tangent.Q1
