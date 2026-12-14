/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2State60
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def box60 : Fin 2 → JetChecker.Box := ![![⟨(-4210855925 : ℚ) / 1152921504606846976, (2105428021 : ℚ) / 576460752303423488⟩, ⟨(-2063035141 : ℚ) / 1152921504606846976, (515758785 : ℚ) / 288230376151711744⟩, ⟨(-963219147 : ℚ) / 576460752303423488, (963219147 : ℚ) / 576460752303423488⟩], ![⟨(-172819208641 : ℚ) / 1152921504606846976, (172819208947 : ℚ) / 1152921504606846976⟩, ⟨(-5423500975 : ℚ) / 288230376151711744, (10847001949 : ℚ) / 576460752303423488⟩, ⟨(-9925268285 : ℚ) / 576460752303423488, (19850536569 : ℚ) / 1152921504606846976⟩]]

def state60 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q2.state60, box60⟩

end ABCFlow.Leg4Tangent.Q2
