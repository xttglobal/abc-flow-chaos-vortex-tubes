/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0State122
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def box122 : Fin 2 → JetChecker.Box := ![![⟨(-3558856917347 : ℚ) / 1152921504606846976, (1779428458491 : ℚ) / 576460752303423488⟩, ⟨(-1106680609941 : ℚ) / 1152921504606846976, (276670152481 : ℚ) / 288230376151711744⟩, ⟨(-11681481569 : ℚ) / 36028797018963968, (373807410197 : ℚ) / 1152921504606846976⟩], ![⟨(-672511939977 : ℚ) / 36028797018963968, (10760191040727 : ℚ) / 576460752303423488⟩, ⟨(-6563873047101 : ℚ) / 1152921504606846976, (1640968261779 : ℚ) / 288230376151711744⟩, ⟨(-545600343483 : ℚ) / 288230376151711744, (1091200686969 : ℚ) / 576460752303423488⟩]]

def state122 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q0.state122, box122⟩

end ABCFlow.Leg8Tangent.Q0
