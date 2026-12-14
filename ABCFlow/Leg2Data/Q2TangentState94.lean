/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2State94
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def box94 : Fin 2 → JetChecker.Box := ![![⟨(-566279709771 : ℚ) / 1152921504606846976, (566279713003 : ℚ) / 1152921504606846976⟩, ⟨(-34307410051 : ℚ) / 576460752303423488, (34307410045 : ℚ) / 576460752303423488⟩, ⟨(-47993488375 : ℚ) / 1152921504606846976, (47993488381 : ℚ) / 1152921504606846976⟩], ![⟨(-1237246785987 : ℚ) / 288230376151711744, (1237246785943 : ℚ) / 288230376151711744⟩, ⟨(-566788364229 : ℚ) / 1152921504606846976, (566788364237 : ℚ) / 1152921504606846976⟩, ⟨(-392281985435 : ℚ) / 1152921504606846976, (392281985431 : ℚ) / 1152921504606846976⟩]]

def state94 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q2.state94, box94⟩

end ABCFlow.Leg2Tangent.Q2
