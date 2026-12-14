/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0State119
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def box119 : Fin 2 → JetChecker.Box := ![![⟨(-1100029303587 : ℚ) / 576460752303423488, (2200058605927 : ℚ) / 1152921504606846976⟩, ⟨(-1338084317445 : ℚ) / 1152921504606846976, (1338084317403 : ℚ) / 1152921504606846976⟩, ⟨(-561630141559 : ℚ) / 1152921504606846976, (280815070767 : ℚ) / 576460752303423488⟩], ![⟨(-7075262177343 : ℚ) / 576460752303423488, (7075262177353 : ℚ) / 576460752303423488⟩, ⟨(-8388923221719 : ℚ) / 1152921504606846976, (8388923221761 : ℚ) / 1152921504606846976⟩, ⟨(-3463006342959 : ℚ) / 1152921504606846976, (1731503171499 : ℚ) / 576460752303423488⟩]]

def state119 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q0.state119, box119⟩

end ABCFlow.Leg7Tangent.Q0
