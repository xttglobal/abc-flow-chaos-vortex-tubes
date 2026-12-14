/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2State53
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def box53 : Fin 2 → JetChecker.Box := ![![⟨(-769577821 : ℚ) / 1152921504606846976, (769576897 : ℚ) / 1152921504606846976⟩, ⟨(-54159605 : ℚ) / 288230376151711744, (108319205 : ℚ) / 576460752303423488⟩, ⟨(-728837 : ℚ) / 4503599627370496, (186582273 : ℚ) / 1152921504606846976⟩], ![⟨(-29510332825 : ℚ) / 576460752303423488, (29510332881 : ℚ) / 576460752303423488⟩, ⟨(-901193451 : ℚ) / 288230376151711744, (1802386899 : ℚ) / 576460752303423488⟩, ⟨(-324194907 : ℚ) / 144115188075855872, (1296779629 : ℚ) / 576460752303423488⟩]]

def state53 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q2.state53, box53⟩

end ABCFlow.Leg3Tangent.Q2
