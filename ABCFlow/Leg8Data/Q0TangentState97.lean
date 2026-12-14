/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0State97
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def box97 : Fin 2 → JetChecker.Box := ![![⟨(-208827493111 : ℚ) / 288230376151711744, (835309971143 : ℚ) / 1152921504606846976⟩, ⟨(-3188319255 : ℚ) / 36028797018963968, (102026216165 : ℚ) / 1152921504606846976⟩, ⟨(-74088024145 : ℚ) / 1152921504606846976, (18522006035 : ℚ) / 288230376151711744⟩], ![⟨(-6227895317599 : ℚ) / 1152921504606846976, (6227895324667 : ℚ) / 1152921504606846976⟩, ⟨(-349782104391 : ℚ) / 576460752303423488, (43722763049 : ℚ) / 72057594037927936⟩, ⟨(-495919323967 : ℚ) / 1152921504606846976, (247959661985 : ℚ) / 576460752303423488⟩]]

def state97 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q0.state97, box97⟩

end ABCFlow.Leg8Tangent.Q0
