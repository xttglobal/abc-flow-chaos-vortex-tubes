/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State66
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box66 : Fin 2 → JetChecker.Box := ![![⟨(-1537892031 : ℚ) / 576460752303423488, (3075783945 : ℚ) / 1152921504606846976⟩, ⟨(-143944289 : ℚ) / 576460752303423488, (287888573 : ℚ) / 1152921504606846976⟩, ⟨(-148202527 : ℚ) / 576460752303423488, (296405041 : ℚ) / 1152921504606846976⟩], ![⟨(-44544047871 : ℚ) / 576460752303423488, (89088095721 : ℚ) / 1152921504606846976⟩, ⟨(-5197150443 : ℚ) / 1152921504606846976, (649643805 : ℚ) / 144115188075855872⟩, ⟨(-1348172327 : ℚ) / 288230376151711744, (2696344651 : ℚ) / 576460752303423488⟩]]

def state66 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state66, box66⟩

end ABCFlow.Leg6Tangent.Q2
