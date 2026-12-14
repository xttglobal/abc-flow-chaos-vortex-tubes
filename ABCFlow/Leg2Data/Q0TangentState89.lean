/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0State89
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def box89 : Fin 2 → JetChecker.Box := ![![⟨(-325532504651 : ℚ) / 1152921504606846976, (325532504009 : ℚ) / 1152921504606846976⟩, ⟨(-67808135239 : ℚ) / 1152921504606846976, (67808135227 : ℚ) / 1152921504606846976⟩, ⟨(-40889607423 : ℚ) / 1152921504606846976, (40889607427 : ℚ) / 1152921504606846976⟩], ![⟨(-1424968883951 : ℚ) / 576460752303423488, (1424968884179 : ℚ) / 576460752303423488⟩, ⟨(-566547442299 : ℚ) / 1152921504606846976, (566547442279 : ℚ) / 1152921504606846976⟩, ⟨(-85230772525 : ℚ) / 288230376151711744, (5326923283 : ℚ) / 18014398509481984⟩]]

def state89 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q0.state89, box89⟩

end ABCFlow.Leg2Tangent.Q0
