/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0State109
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def box109 : Fin 2 → JetChecker.Box := ![![⟨(-387816572439 : ℚ) / 1152921504606846976, (96954142999 : ℚ) / 288230376151711744⟩, ⟨(-348259735321 : ℚ) / 1152921504606846976, (348259735329 : ℚ) / 1152921504606846976⟩, ⟨(-299107852539 : ℚ) / 1152921504606846976, (149553926265 : ℚ) / 576460752303423488⟩], ![⟨(-169772687751 : ℚ) / 72057594037927936, (2716363006409 : ℚ) / 1152921504606846976⟩, ⟨(-1073301608281 : ℚ) / 576460752303423488, (536650804141 : ℚ) / 288230376151711744⟩, ⟨(-1751661178651 : ℚ) / 1152921504606846976, (1751661178657 : ℚ) / 1152921504606846976⟩]]

def state109 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q0.state109, box109⟩

end ABCFlow.Leg8Tangent.Q0
