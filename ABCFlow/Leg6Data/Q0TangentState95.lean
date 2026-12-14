/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State95
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box95 : Fin 2 → JetChecker.Box := ![![⟨(-5547941663 : ℚ) / 576460752303423488, (11095883291 : ℚ) / 1152921504606846976⟩, ⟨(-13752654421 : ℚ) / 1152921504606846976, (13752654567 : ℚ) / 1152921504606846976⟩, ⟨(-163152575 : ℚ) / 576460752303423488, (163152573 : ℚ) / 576460752303423488⟩], ![⟨(-197191942509 : ℚ) / 1152921504606846976, (98595971223 : ℚ) / 576460752303423488⟩, ⟨(-27481160581 : ℚ) / 144115188075855872, (109924642323 : ℚ) / 576460752303423488⟩, ⟨(-5216721617 : ℚ) / 1152921504606846976, (5216721615 : ℚ) / 1152921504606846976⟩]]

def state95 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state95, box95⟩

end ABCFlow.Leg6Tangent.Q0
