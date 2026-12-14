/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State181
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box181 : Fin 2 → JetChecker.Box := ![![⟨(-8494717660385 : ℚ) / 1152921504606846976, (8494717663611 : ℚ) / 1152921504606846976⟩, ⟨(-2849100931259 : ℚ) / 1152921504606846976, (2849100931355 : ℚ) / 1152921504606846976⟩, ⟨(-2046016002237 : ℚ) / 1152921504606846976, (1023008001093 : ℚ) / 576460752303423488⟩], ![⟨(-11864310922331 : ℚ) / 288230376151711744, (11864310922805 : ℚ) / 288230376151711744⟩, ⟨(-7136392531333 : ℚ) / 576460752303423488, (14272785062705 : ℚ) / 1152921504606846976⟩, ⟨(-10065736358743 : ℚ) / 1152921504606846976, (5032868179367 : ℚ) / 576460752303423488⟩]]

def state181 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state181, box181⟩

end ABCFlow.Leg6Tangent.Q2
