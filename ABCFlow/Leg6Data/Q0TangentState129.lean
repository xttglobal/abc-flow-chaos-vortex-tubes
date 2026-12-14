/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State129
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box129 : Fin 2 → JetChecker.Box := ![![⟨(-558422177417 : ℚ) / 1152921504606846976, (558422181381 : ℚ) / 1152921504606846976⟩, ⟨(-632337579 : ℚ) / 9007199254740992, (40469605141 : ℚ) / 576460752303423488⟩, ⟨(-28316478493 : ℚ) / 576460752303423488, (14158239247 : ℚ) / 288230376151711744⟩], ![⟨(-8581954238579 : ℚ) / 1152921504606846976, (2145488559493 : ℚ) / 288230376151711744⟩, ⟨(-672560635743 : ℚ) / 1152921504606846976, (672560635741 : ℚ) / 1152921504606846976⟩, ⟨(-357317399779 : ℚ) / 1152921504606846976, (357317399777 : ℚ) / 1152921504606846976⟩]]

def state129 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state129, box129⟩

end ABCFlow.Leg6Tangent.Q0
