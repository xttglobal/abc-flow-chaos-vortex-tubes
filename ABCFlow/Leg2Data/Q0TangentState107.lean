/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0State107
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def box107 : Fin 2 → JetChecker.Box := ![![⟨(-40851409591 : ℚ) / 144115188075855872, (81702819057 : ℚ) / 288230376151711744⟩, ⟨(-117722121087 : ℚ) / 576460752303423488, (14715265135 : ℚ) / 72057594037927936⟩, ⟨(-78277507121 : ℚ) / 576460752303423488, (156555014247 : ℚ) / 1152921504606846976⟩], ![⟨(-2716803083435 : ℚ) / 1152921504606846976, (2716803083795 : ℚ) / 1152921504606846976⟩, ⟨(-1697763151039 : ℚ) / 1152921504606846976, (1697763150999 : ℚ) / 1152921504606846976⟩, ⟨(-1066210935671 : ℚ) / 1152921504606846976, (533105467843 : ℚ) / 576460752303423488⟩]]

def state107 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q0.state107, box107⟩

end ABCFlow.Leg2Tangent.Q0
