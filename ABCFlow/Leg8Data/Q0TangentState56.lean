/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0State56
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def box56 : Fin 2 → JetChecker.Box := ![![⟨(-2162818809 : ℚ) / 1152921504606846976, (2162818375 : ℚ) / 1152921504606846976⟩, ⟨(-428721663 : ℚ) / 576460752303423488, (214360831 : ℚ) / 288230376151711744⟩, ⟨(-348554489 : ℚ) / 576460752303423488, (348554489 : ℚ) / 576460752303423488⟩], ![⟨(-98233847369 : ℚ) / 1152921504606846976, (98233849851 : ℚ) / 1152921504606846976⟩, ⟨(-4477279059 : ℚ) / 576460752303423488, (4477279063 : ℚ) / 576460752303423488⟩, ⟨(-6807605093 : ℚ) / 1152921504606846976, (3403802547 : ℚ) / 576460752303423488⟩]]

def state56 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q0.state56, box56⟩

end ABCFlow.Leg8Tangent.Q0
