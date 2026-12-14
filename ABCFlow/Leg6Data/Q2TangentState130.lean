/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State130
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box130 : Fin 2 → JetChecker.Box := ![![⟨(-513615785779 : ℚ) / 1152921504606846976, (256807895139 : ℚ) / 576460752303423488⟩, ⟨(-96764139673 : ℚ) / 1152921504606846976, (12095517489 : ℚ) / 144115188075855872⟩, ⟨(-16132679947 : ℚ) / 288230376151711744, (32265359893 : ℚ) / 576460752303423488⟩], ![⟨(-7809182941725 : ℚ) / 1152921504606846976, (7809182944411 : ℚ) / 1152921504606846976⟩, ⟨(-24856066853 : ℚ) / 36028797018963968, (795394139427 : ℚ) / 1152921504606846976⟩, ⟨(-101843323881 : ℚ) / 288230376151711744, (203686647761 : ℚ) / 576460752303423488⟩]]

def state130 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state130, box130⟩

end ABCFlow.Leg6Tangent.Q2
