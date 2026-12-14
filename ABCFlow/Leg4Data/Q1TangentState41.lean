/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1State41
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def box41 : Fin 2 → JetChecker.Box := ![![⟨(-48391125 : ℚ) / 1152921504606846976, (24195647 : ℚ) / 576460752303423488⟩, ⟨(-6078179 : ℚ) / 576460752303423488, (379887 : ℚ) / 36028797018963968⟩, ⟨(-7132795 : ℚ) / 1152921504606846976, (1783199 : ℚ) / 288230376151711744⟩], ![⟨(-1926146947 : ℚ) / 288230376151711744, (3852293785 : ℚ) / 576460752303423488⟩, ⟨(-295252143 : ℚ) / 288230376151711744, (590504273 : ℚ) / 576460752303423488⟩, ⟨(-201329275 : ℚ) / 576460752303423488, (201329275 : ℚ) / 576460752303423488⟩]]

def state41 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q1.state41, box41⟩

end ABCFlow.Leg4Tangent.Q1
