/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State98
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box98 : Fin 2 → JetChecker.Box := ![![⟨(-9238362533 : ℚ) / 576460752303423488, (2309590637 : ℚ) / 144115188075855872⟩, ⟨(-9875384583 : ℚ) / 576460752303423488, (617211543 : ℚ) / 36028797018963968⟩, ⟨(-136019473 : ℚ) / 576460752303423488, (8501217 : ℚ) / 36028797018963968⟩], ![⟨(-316748191625 : ℚ) / 1152921504606846976, (316748191555 : ℚ) / 1152921504606846976⟩, ⟨(-315621816893 : ℚ) / 1152921504606846976, (157810908445 : ℚ) / 576460752303423488⟩, ⟨(-1065661975 : ℚ) / 288230376151711744, (2131323949 : ℚ) / 576460752303423488⟩]]

def state98 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state98, box98⟩

end ABCFlow.Leg6Tangent.Q0
