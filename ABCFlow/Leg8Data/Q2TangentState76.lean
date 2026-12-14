/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2State76
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def box76 : Fin 2 → JetChecker.Box := ![![⟨(-6801282683 : ℚ) / 144115188075855872, (13602565241 : ℚ) / 288230376151711744⟩, ⟨(-10693672091 : ℚ) / 288230376151711744, (1336709011 : ℚ) / 36028797018963968⟩, ⟨(-5958275651 : ℚ) / 144115188075855872, (47666205205 : ℚ) / 1152921504606846976⟩], ![⟨(-217646936341 : ℚ) / 576460752303423488, (3400733379 : ℚ) / 9007199254740992⟩, ⟨(-38920857875 : ℚ) / 144115188075855872, (311366862991 : ℚ) / 1152921504606846976⟩, ⟨(-345210999455 : ℚ) / 1152921504606846976, (172605499723 : ℚ) / 576460752303423488⟩]]

def state76 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q2.state76, box76⟩

end ABCFlow.Leg8Tangent.Q2
