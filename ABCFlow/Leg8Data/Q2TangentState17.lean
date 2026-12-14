/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2State17
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def box17 : Fin 2 → JetChecker.Box := ![![⟨(-485759 : ℚ) / 1152921504606846976, (3795 : ℚ) / 9007199254740992⟩, ⟨(-366253 : ℚ) / 1152921504606846976, (366249 : ℚ) / 1152921504606846976⟩, ⟨(-112493 : ℚ) / 1152921504606846976, (56247 : ℚ) / 576460752303423488⟩], ![⟨(-106774599 : ℚ) / 1152921504606846976, (53387305 : ℚ) / 576460752303423488⟩, ⟨(-80572519 : ℚ) / 1152921504606846976, (2517891 : ℚ) / 36028797018963968⟩, ⟨(-24526345 : ℚ) / 1152921504606846976, (6131587 : ℚ) / 288230376151711744⟩]]

def state17 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q2.state17, box17⟩

end ABCFlow.Leg8Tangent.Q2
