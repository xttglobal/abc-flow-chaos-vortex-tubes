/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State84
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box84 : Fin 2 → JetChecker.Box := ![![⟨(-4976977001 : ℚ) / 1152921504606846976, (77765265 : ℚ) / 18014398509481984⟩, ⟨(-482585765 : ℚ) / 144115188075855872, (3860686165 : ℚ) / 1152921504606846976⟩, ⟨(-1458790413 : ℚ) / 1152921504606846976, (364697597 : ℚ) / 288230376151711744⟩], ![⟨(-11764783821 : ℚ) / 144115188075855872, (94118270571 : ℚ) / 1152921504606846976⟩, ⟨(-15409288087 : ℚ) / 288230376151711744, (61637152367 : ℚ) / 1152921504606846976⟩, ⟨(-2914175893 : ℚ) / 144115188075855872, (23313407129 : ℚ) / 1152921504606846976⟩]]

def state84 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state84, box84⟩

end ABCFlow.Leg6Tangent.Q2
