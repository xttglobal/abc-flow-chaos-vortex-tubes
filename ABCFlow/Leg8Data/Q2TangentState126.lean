/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2State126
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def box126 : Fin 2 → JetChecker.Box := ![![⟨(-6121365824967 : ℚ) / 1152921504606846976, (3060682911759 : ℚ) / 576460752303423488⟩, ⟨(-905205018011 : ℚ) / 1152921504606846976, (113150627251 : ℚ) / 144115188075855872⟩, ⟨(-65213396425 : ℚ) / 288230376151711744, (8151674553 : ℚ) / 36028797018963968⟩], ![⟨(-37086602157641 : ℚ) / 1152921504606846976, (4635825269639 : ℚ) / 144115188075855872⟩, ⟨(-1344802091461 : ℚ) / 288230376151711744, (5379208365839 : ℚ) / 1152921504606846976⟩, ⟨(-762892187139 : ℚ) / 576460752303423488, (1525784374273 : ℚ) / 1152921504606846976⟩]]

def state126 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q2.state126, box126⟩

end ABCFlow.Leg8Tangent.Q2
