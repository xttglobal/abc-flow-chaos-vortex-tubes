/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0State63
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def box63 : Fin 2 → JetChecker.Box := ![![⟨(-1052068803 : ℚ) / 144115188075855872, (2104137445 : ℚ) / 288230376151711744⟩, ⟨(-6051292127 : ℚ) / 1152921504606846976, (6051292123 : ℚ) / 1152921504606846976⟩, ⟨(-6344115739 : ℚ) / 1152921504606846976, (3172057871 : ℚ) / 576460752303423488⟩], ![⟨(-6205684181 : ℚ) / 36028797018963968, (198581894255 : ℚ) / 1152921504606846976⟩, ⟨(-13825266189 : ℚ) / 288230376151711744, (55301064751 : ℚ) / 1152921504606846976⟩, ⟨(-57407373435 : ℚ) / 1152921504606846976, (57407373435 : ℚ) / 1152921504606846976⟩]]

def state63 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q0.state63, box63⟩

end ABCFlow.Leg2Tangent.Q0
