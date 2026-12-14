/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3State52
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def box52 : Fin 2 → JetChecker.Box := ![![⟨(-556181507 : ℚ) / 1152921504606846976, (556180485 : ℚ) / 1152921504606846976⟩, ⟨(-135244907 : ℚ) / 1152921504606846976, (135244887 : ℚ) / 1152921504606846976⟩, ⟨(-60619825 : ℚ) / 576460752303423488, (30309913 : ℚ) / 288230376151711744⟩], ![⟨(-49784557871 : ℚ) / 1152921504606846976, (49784558541 : ℚ) / 1152921504606846976⟩, ⟨(-2648181699 : ℚ) / 1152921504606846976, (1324090851 : ℚ) / 576460752303423488⟩, ⟨(-1845569857 : ℚ) / 1152921504606846976, (1845569857 : ℚ) / 1152921504606846976⟩]]

def state52 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q3.state52, box52⟩

end ABCFlow.Leg4Tangent.Q3
