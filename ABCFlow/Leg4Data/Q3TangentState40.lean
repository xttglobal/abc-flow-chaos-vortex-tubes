/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3State40
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def box40 : Fin 2 → JetChecker.Box := ![![⟨(-38955281 : ℚ) / 1152921504606846976, (38955129 : ℚ) / 1152921504606846976⟩, ⟨(-2640535 : ℚ) / 288230376151711744, (5281053 : ℚ) / 576460752303423488⟩, ⟨(-2876903 : ℚ) / 576460752303423488, (5753807 : ℚ) / 1152921504606846976⟩], ![⟨(-6481355553 : ℚ) / 1152921504606846976, (1620338913 : ℚ) / 288230376151711744⟩, ⟨(-574716153 : ℚ) / 576460752303423488, (1149432315 : ℚ) / 1152921504606846976⟩, ⟨(-367444823 : ℚ) / 1152921504606846976, (183722411 : ℚ) / 576460752303423488⟩]]

def state40 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q3.state40, box40⟩

end ABCFlow.Leg4Tangent.Q3
