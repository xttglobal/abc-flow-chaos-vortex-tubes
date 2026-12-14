/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0State53
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def box53 : Fin 2 → JetChecker.Box := ![![⟨(-987384973 : ℚ) / 1152921504606846976, (987384689 : ℚ) / 1152921504606846976⟩, ⟨(-288161301 : ℚ) / 1152921504606846976, (18010081 : ℚ) / 72057594037927936⟩, ⟨(-248558689 : ℚ) / 1152921504606846976, (7767459 : ℚ) / 36028797018963968⟩], ![⟨(-30038999069 : ℚ) / 576460752303423488, (15019499939 : ℚ) / 288230376151711744⟩, ⟨(-3920231835 : ℚ) / 1152921504606846976, (980057961 : ℚ) / 288230376151711744⟩, ⟨(-1424941561 : ℚ) / 576460752303423488, (2849883123 : ℚ) / 1152921504606846976⟩]]

def state53 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q0.state53, box53⟩

end ABCFlow.Leg8Tangent.Q0
