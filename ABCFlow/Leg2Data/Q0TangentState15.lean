/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0State15
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def box15 : Fin 2 → JetChecker.Box := ![![⟨(-332373 : ℚ) / 1152921504606846976, (332381 : ℚ) / 1152921504606846976⟩, ⟨(-116451 : ℚ) / 576460752303423488, (116449 : ℚ) / 576460752303423488⟩, ⟨(-49775 : ℚ) / 576460752303423488, (24887 : ℚ) / 288230376151711744⟩], ![⟨(-83911209 : ℚ) / 1152921504606846976, (20977803 : ℚ) / 288230376151711744⟩, ⟨(-14729683 : ℚ) / 288230376151711744, (29459367 : ℚ) / 576460752303423488⟩, ⟨(-12596577 : ℚ) / 576460752303423488, (25193155 : ℚ) / 1152921504606846976⟩]]

def state15 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q0.state15, box15⟩

end ABCFlow.Leg2Tangent.Q0
