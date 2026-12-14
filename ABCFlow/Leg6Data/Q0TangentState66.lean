/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State66
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box66 : Fin 2 → JetChecker.Box := ![![⟨(-1536495957 : ℚ) / 576460752303423488, (1536495895 : ℚ) / 576460752303423488⟩, ⟨(-143479479 : ℚ) / 576460752303423488, (286958959 : ℚ) / 1152921504606846976⟩, ⟨(-295695971 : ℚ) / 1152921504606846976, (295695963 : ℚ) / 1152921504606846976⟩], ![⟨(-11131944211 : ℚ) / 144115188075855872, (89055553531 : ℚ) / 1152921504606846976⟩, ⟨(-5181866825 : ℚ) / 1152921504606846976, (1295466705 : ℚ) / 288230376151711744⟩, ⟨(-5380374361 : ℚ) / 1152921504606846976, (5380374357 : ℚ) / 1152921504606846976⟩]]

def state66 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state66, box66⟩

end ABCFlow.Leg6Tangent.Q0
