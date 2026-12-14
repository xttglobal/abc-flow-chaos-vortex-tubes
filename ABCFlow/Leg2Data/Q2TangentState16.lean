/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2State16
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def box16 : Fin 2 → JetChecker.Box := ![![⟨(-94701 : ℚ) / 288230376151711744, (189403 : ℚ) / 576460752303423488⟩, ⟨(-272861 : ℚ) / 1152921504606846976, (136433 : ℚ) / 576460752303423488⟩, ⟨(-98333 : ℚ) / 1152921504606846976, (24583 : ℚ) / 288230376151711744⟩], ![⟨(-95510609 : ℚ) / 1152921504606846976, (23877653 : ℚ) / 288230376151711744⟩, ⟨(-68893373 : ℚ) / 1152921504606846976, (68893371 : ℚ) / 1152921504606846976⟩, ⟨(-24746403 : ℚ) / 1152921504606846976, (6186601 : ℚ) / 288230376151711744⟩]]

def state16 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q2.state16, box16⟩

end ABCFlow.Leg2Tangent.Q2
