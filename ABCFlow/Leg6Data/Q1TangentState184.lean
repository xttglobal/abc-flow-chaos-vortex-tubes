/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State184
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box184 : Fin 2 → JetChecker.Box := ![![⟨(-13415473846123 : ℚ) / 1152921504606846976, (13415473849041 : ℚ) / 1152921504606846976⟩, ⟨(-1418505255719 : ℚ) / 576460752303423488, (1418505255727 : ℚ) / 576460752303423488⟩, ⟨(-976370253951 : ℚ) / 576460752303423488, (244092563491 : ℚ) / 144115188075855872⟩], ![⟨(-73528332684253 : ℚ) / 1152921504606846976, (36764166340653 : ℚ) / 576460752303423488⟩, ⟨(-14153368759243 : ℚ) / 1152921504606846976, (14153368759245 : ℚ) / 1152921504606846976⟩, ⟨(-4791761705667 : ℚ) / 576460752303423488, (9583523411309 : ℚ) / 1152921504606846976⟩]]

def state184 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state184, box184⟩

end ABCFlow.Leg6Tangent.Q1
