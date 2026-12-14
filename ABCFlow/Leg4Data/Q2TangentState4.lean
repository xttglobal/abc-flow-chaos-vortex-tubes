/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2State4
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def box4 : Fin 2 → JetChecker.Box := ![![⟨(-13363 : ℚ) / 576460752303423488, (26725 : ℚ) / 1152921504606846976⟩, ⟨(-22245 : ℚ) / 1152921504606846976, (22243 : ℚ) / 1152921504606846976⟩, ⟨(-21421 : ℚ) / 1152921504606846976, (5355 : ℚ) / 288230376151711744⟩], ![⟨(-7386421 : ℚ) / 1152921504606846976, (7386423 : ℚ) / 1152921504606846976⟩, ⟨(-6175619 : ℚ) / 1152921504606846976, (6175619 : ℚ) / 1152921504606846976⟩, ⟨(-5951241 : ℚ) / 1152921504606846976, (5951243 : ℚ) / 1152921504606846976⟩]]

def state4 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q2.state4, box4⟩

end ABCFlow.Leg4Tangent.Q2
