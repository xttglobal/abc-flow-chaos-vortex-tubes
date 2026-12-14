/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3State5
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def box5 : Fin 2 → JetChecker.Box := ![![⟨(-39341 : ℚ) / 1152921504606846976, (19671 : ℚ) / 576460752303423488⟩, ⟨(-1913 : ℚ) / 72057594037927936, (30609 : ℚ) / 1152921504606846976⟩, ⟨(-8059 : ℚ) / 288230376151711744, (8059 : ℚ) / 288230376151711744⟩], ![⟨(-4804029 : ℚ) / 576460752303423488, (9608057 : ℚ) / 1152921504606846976⟩, ⟨(-7516457 : ℚ) / 1152921504606846976, (7516455 : ℚ) / 1152921504606846976⟩, ⟨(-7923309 : ℚ) / 1152921504606846976, (7923311 : ℚ) / 1152921504606846976⟩]]

def state5 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q3.state5, box5⟩

end ABCFlow.Leg2Tangent.Q3
