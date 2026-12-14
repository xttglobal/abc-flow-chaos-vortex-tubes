/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State168
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box168 : Fin 2 → JetChecker.Box := ![![⟨(-1975263943477 : ℚ) / 1152921504606846976, (1975263947719 : ℚ) / 1152921504606846976⟩, ⟨(-70736119257 : ℚ) / 72057594037927936, (1131777908209 : ℚ) / 1152921504606846976⟩, ⟨(-621143729199 : ℚ) / 1152921504606846976, (621143729207 : ℚ) / 1152921504606846976⟩], ![⟨(-9408165692403 : ℚ) / 576460752303423488, (18816331384061 : ℚ) / 1152921504606846976⟩, ⟨(-188083175677 : ℚ) / 36028797018963968, (752332702707 : ℚ) / 144115188075855872⟩, ⟨(-382229336253 : ℚ) / 144115188075855872, (3057834690023 : ℚ) / 1152921504606846976⟩]]

def state168 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state168, box168⟩

end ABCFlow.Leg6Tangent.Q0
