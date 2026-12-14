/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0State90
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def box90 : Fin 2 → JetChecker.Box := ![![⟨(-184660542701 : ℚ) / 576460752303423488, (92330271171 : ℚ) / 288230376151711744⟩, ⟨(-33720137579 : ℚ) / 576460752303423488, (33720137573 : ℚ) / 576460752303423488⟩, ⟨(-40021379341 : ℚ) / 1152921504606846976, (40021379345 : ℚ) / 1152921504606846976⟩], ![⟨(-3230756392759 : ℚ) / 1152921504606846976, (1615378196635 : ℚ) / 576460752303423488⟩, ⟨(-281398915097 : ℚ) / 576460752303423488, (281398915087 : ℚ) / 576460752303423488⟩, ⟨(-332943140341 : ℚ) / 1152921504606846976, (332943140353 : ℚ) / 1152921504606846976⟩]]

def state90 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q0.state90, box90⟩

end ABCFlow.Leg2Tangent.Q0
