/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2State117
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def box117 : Fin 2 → JetChecker.Box := ![![⟨(-847575476127 : ℚ) / 1152921504606846976, (423787738097 : ℚ) / 576460752303423488⟩, ⟨(-362068273337 : ℚ) / 576460752303423488, (362068273335 : ℚ) / 576460752303423488⟩, ⟨(-196806292117 : ℚ) / 576460752303423488, (393612584239 : ℚ) / 1152921504606846976⟩], ![⟨(-5984295523963 : ℚ) / 1152921504606846976, (5984295524115 : ℚ) / 1152921504606846976⟩, ⟨(-4858692304229 : ℚ) / 1152921504606846976, (4858692304223 : ℚ) / 1152921504606846976⟩, ⟨(-1293796753307 : ℚ) / 576460752303423488, (1293796753295 : ℚ) / 576460752303423488⟩]]

def state117 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q2.state117, box117⟩

end ABCFlow.Leg4Tangent.Q2
