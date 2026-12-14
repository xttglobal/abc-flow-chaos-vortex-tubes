/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0State83
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def box83 : Fin 2 → JetChecker.Box := ![![⟨(-189567668273 : ℚ) / 1152921504606846976, (189567666915 : ℚ) / 1152921504606846976⟩, ⟨(-80877095303 : ℚ) / 1152921504606846976, (631852307 : ℚ) / 9007199254740992⟩, ⟨(-47090193781 : ℚ) / 576460752303423488, (94180387557 : ℚ) / 1152921504606846976⟩], ![⟨(-757444768927 : ℚ) / 576460752303423488, (1514889537931 : ℚ) / 1152921504606846976⟩, ⟨(-616735488385 : ℚ) / 1152921504606846976, (616735488379 : ℚ) / 1152921504606846976⟩, ⟨(-179273403943 : ℚ) / 288230376151711744, (179273403947 : ℚ) / 288230376151711744⟩]]

def state83 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q0.state83, box83⟩

end ABCFlow.Leg7Tangent.Q0
