/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State76
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box76 : Fin 2 → JetChecker.Box := ![![⟨(-1240698421 : ℚ) / 576460752303423488, (2481396725 : ℚ) / 1152921504606846976⟩, ⟨(-1056957967 : ℚ) / 1152921504606846976, (1056957971 : ℚ) / 1152921504606846976⟩, ⟨(-59573757 : ℚ) / 72057594037927936, (953180111 : ℚ) / 1152921504606846976⟩], ![⟨(-58007326519 : ℚ) / 1152921504606846976, (58007326555 : ℚ) / 1152921504606846976⟩, ⟨(-16855203801 : ℚ) / 1152921504606846976, (8427601899 : ℚ) / 576460752303423488⟩, ⟨(-15222956289 : ℚ) / 1152921504606846976, (15222956289 : ℚ) / 1152921504606846976⟩]]

def state76 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state76, box76⟩

end ABCFlow.Leg6Tangent.Q3
