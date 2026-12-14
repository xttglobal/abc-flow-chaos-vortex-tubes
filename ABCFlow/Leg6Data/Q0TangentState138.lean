/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State138
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box138 : Fin 2 → JetChecker.Box := ![![⟨(-480338738265 : ℚ) / 1152921504606846976, (480338739977 : ℚ) / 1152921504606846976⟩, ⟨(-143324265583 : ℚ) / 1152921504606846976, (35831066439 : ℚ) / 288230376151711744⟩, ⟨(-41867370507 : ℚ) / 288230376151711744, (167469482037 : ℚ) / 1152921504606846976⟩], ![⟨(-2854376445105 : ℚ) / 576460752303423488, (5708752889915 : ℚ) / 1152921504606846976⟩, ⟨(-1062046000749 : ℚ) / 1152921504606846976, (531023000373 : ℚ) / 576460752303423488⟩, ⟨(-8208639501 : ℚ) / 9007199254740992, (525352928063 : ℚ) / 576460752303423488⟩]]

def state138 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state138, box138⟩

end ABCFlow.Leg6Tangent.Q0
