/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2State15
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def box15 : Fin 2 → JetChecker.Box := ![![⟨(-72451 : ℚ) / 288230376151711744, (72451 : ℚ) / 288230376151711744⟩, ⟨(-101497 : ℚ) / 576460752303423488, (202993 : ℚ) / 1152921504606846976⟩, ⟨(-86693 : ℚ) / 1152921504606846976, (86691 : ℚ) / 1152921504606846976⟩], ![⟨(-83452011 : ℚ) / 1152921504606846976, (83452015 : ℚ) / 1152921504606846976⟩, ⟨(-58567179 : ℚ) / 1152921504606846976, (58567179 : ℚ) / 1152921504606846976⟩, ⟨(-25017027 : ℚ) / 1152921504606846976, (6254257 : ℚ) / 288230376151711744⟩]]

def state15 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q2.state15, box15⟩

end ABCFlow.Leg4Tangent.Q2
