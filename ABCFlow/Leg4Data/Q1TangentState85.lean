/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1State85
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def box85 : Fin 2 → JetChecker.Box := ![![⟨(-175524457461 : ℚ) / 1152921504606846976, (175524459129 : ℚ) / 1152921504606846976⟩, ⟨(-66778674691 : ℚ) / 1152921504606846976, (8347334337 : ℚ) / 144115188075855872⟩, ⟨(-34605129803 : ℚ) / 576460752303423488, (17302564901 : ℚ) / 288230376151711744⟩], ![⟨(-1512000639211 : ℚ) / 1152921504606846976, (1512000637103 : ℚ) / 1152921504606846976⟩, ⟨(-545141638117 : ℚ) / 1152921504606846976, (17035676191 : ℚ) / 36028797018963968⟩, ⟨(-8818388365 : ℚ) / 18014398509481984, (282188427683 : ℚ) / 576460752303423488⟩]]

def state85 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q1.state85, box85⟩

end ABCFlow.Leg4Tangent.Q1
