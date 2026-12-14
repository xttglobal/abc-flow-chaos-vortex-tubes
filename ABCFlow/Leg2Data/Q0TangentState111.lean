/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0State111
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def box111 : Fin 2 → JetChecker.Box := ![![⟨(-154020029359 : ℚ) / 576460752303423488, (308040058393 : ℚ) / 1152921504606846976⟩, ⟨(-354558584873 : ℚ) / 1152921504606846976, (354558584863 : ℚ) / 1152921504606846976⟩, ⟨(-312375110667 : ℚ) / 1152921504606846976, (78093777669 : ℚ) / 288230376151711744⟩], ![⟨(-2431590436913 : ℚ) / 1152921504606846976, (75987201161 : ℚ) / 36028797018963968⟩, ⟨(-1251073196513 : ℚ) / 576460752303423488, (1251073196499 : ℚ) / 576460752303423488⟩, ⟨(-530500226663 : ℚ) / 288230376151711744, (1061000453339 : ℚ) / 576460752303423488⟩]]

def state111 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q0.state111, box111⟩

end ABCFlow.Leg2Tangent.Q0
