/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0State120
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def box120 : Fin 2 → JetChecker.Box := ![![⟨(-2623851923241 : ℚ) / 1152921504606846976, (1311925961467 : ℚ) / 576460752303423488⟩, ⟨(-1186197328271 : ℚ) / 1152921504606846976, (1186197328253 : ℚ) / 1152921504606846976⟩, ⟨(-418936226815 : ℚ) / 1152921504606846976, (209468113401 : ℚ) / 576460752303423488⟩], ![⟨(-15903284225683 : ℚ) / 1152921504606846976, (15903284227495 : ℚ) / 1152921504606846976⟩, ⟨(-1760258661781 : ℚ) / 288230376151711744, (3520517323571 : ℚ) / 576460752303423488⟩, ⟨(-1223463852253 : ℚ) / 576460752303423488, (38233245383 : ℚ) / 18014398509481984⟩]]

def state120 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q0.state120, box120⟩

end ABCFlow.Leg8Tangent.Q0
