/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3State10
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def box10 : Fin 2 → JetChecker.Box := ![![⟨(-128171 : ℚ) / 1152921504606846976, (128173 : ℚ) / 1152921504606846976⟩, ⟨(-54625 : ℚ) / 576460752303423488, (109249 : ℚ) / 1152921504606846976⟩, ⟨(-10261 : ℚ) / 144115188075855872, (41043 : ℚ) / 576460752303423488⟩], ![⟨(-29093459 : ℚ) / 1152921504606846976, (29093461 : ℚ) / 1152921504606846976⟩, ⟨(-24883873 : ℚ) / 1152921504606846976, (6220969 : ℚ) / 288230376151711744⟩, ⟨(-18737407 : ℚ) / 1152921504606846976, (73193 : ℚ) / 4503599627370496⟩]]

def state10 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q3.state10, box10⟩

end ABCFlow.Leg7Tangent.Q3
