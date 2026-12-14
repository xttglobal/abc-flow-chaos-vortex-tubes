/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3State96
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def box96 : Fin 2 → JetChecker.Box := ![![⟨(-319203398403 : ℚ) / 576460752303423488, (638406796831 : ℚ) / 1152921504606846976⟩, ⟨(-73978576683 : ℚ) / 1152921504606846976, (73978576683 : ℚ) / 1152921504606846976⟩, ⟨(-27557774823 : ℚ) / 576460752303423488, (3444721853 : ℚ) / 72057594037927936⟩], ![⟨(-5568980617039 : ℚ) / 1152921504606846976, (5568980614225 : ℚ) / 1152921504606846976⟩, ⟨(-599687089691 : ℚ) / 1152921504606846976, (299843544849 : ℚ) / 576460752303423488⟩, ⟨(-219426377583 : ℚ) / 576460752303423488, (109713188789 : ℚ) / 288230376151711744⟩]]

def state96 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q3.state96, box96⟩

end ABCFlow.Leg2Tangent.Q3
