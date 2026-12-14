/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3State97
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def box97 : Fin 2 → JetChecker.Box := ![![⟨(-373806072031 : ℚ) / 576460752303423488, (747612137937 : ℚ) / 1152921504606846976⟩, ⟨(-41633490331 : ℚ) / 576460752303423488, (83266980667 : ℚ) / 1152921504606846976⟩, ⟨(-63306179735 : ℚ) / 1152921504606846976, (15826544933 : ℚ) / 288230376151711744⟩], ![⟨(-6373815197815 : ℚ) / 1152921504606846976, (6373815201745 : ℚ) / 1152921504606846976⟩, ⟨(-663537690651 : ℚ) / 1152921504606846976, (20735552833 : ℚ) / 36028797018963968⟩, ⟨(-497331006435 : ℚ) / 1152921504606846976, (497331006431 : ℚ) / 1152921504606846976⟩]]

def state97 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q3.state97, box97⟩

end ABCFlow.Leg4Tangent.Q3
