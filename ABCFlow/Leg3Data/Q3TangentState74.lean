/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3State74
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def box74 : Fin 2 → JetChecker.Box := ![![⟨(-6348711837 : ℚ) / 288230376151711744, (12697423833 : ℚ) / 576460752303423488⟩, ⟨(-29467431693 : ℚ) / 1152921504606846976, (29467431699 : ℚ) / 1152921504606846976⟩, ⟨(-3065928511 : ℚ) / 144115188075855872, (12263714041 : ℚ) / 576460752303423488⟩], ![⟨(-272319059825 : ℚ) / 1152921504606846976, (272319059055 : ℚ) / 1152921504606846976⟩, ⟨(-33283114617 : ℚ) / 144115188075855872, (133132458457 : ℚ) / 576460752303423488⟩, ⟨(-220244262075 : ℚ) / 1152921504606846976, (220244262065 : ℚ) / 1152921504606846976⟩]]

def state74 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q3.state74, box74⟩

end ABCFlow.Leg3Tangent.Q3
