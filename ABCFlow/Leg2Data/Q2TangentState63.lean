/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2State63
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def box63 : Fin 2 → JetChecker.Box := ![![⟨(-8470301955 : ℚ) / 1152921504606846976, (2117575987 : ℚ) / 288230376151711744⟩, ⟨(-3040075723 : ℚ) / 576460752303423488, (3040075723 : ℚ) / 576460752303423488⟩, ⟨(-798239209 : ℚ) / 144115188075855872, (6385913675 : ℚ) / 1152921504606846976⟩], ![⟨(-49941012747 : ℚ) / 288230376151711744, (199764050897 : ℚ) / 1152921504606846976⟩, ⟨(-27850513663 : ℚ) / 576460752303423488, (27850513663 : ℚ) / 576460752303423488⟩, ⟨(-28963721445 : ℚ) / 576460752303423488, (28963721443 : ℚ) / 576460752303423488⟩]]

def state63 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q2.state63, box63⟩

end ABCFlow.Leg2Tangent.Q2
