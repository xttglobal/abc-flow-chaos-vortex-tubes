/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1State4
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def box4 : Fin 2 → JetChecker.Box := ![![⟨(-28533 : ℚ) / 1152921504606846976, (28535 : ℚ) / 1152921504606846976⟩, ⟨(-371 : ℚ) / 18014398509481984, (23743 : ℚ) / 1152921504606846976⟩, ⟨(-22863 : ℚ) / 1152921504606846976, (22863 : ℚ) / 1152921504606846976⟩], ![⟨(-3710135 : ℚ) / 576460752303423488, (7420271 : ℚ) / 1152921504606846976⟩, ⟨(-3101081 : ℚ) / 576460752303423488, (3101081 : ℚ) / 576460752303423488⟩, ⟨(-2988205 : ℚ) / 576460752303423488, (5976411 : ℚ) / 1152921504606846976⟩]]

def state4 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q1.state4, box4⟩

end ABCFlow.Leg3Tangent.Q1
