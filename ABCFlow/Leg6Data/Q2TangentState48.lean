/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State48
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box48 : Fin 2 → JetChecker.Box := ![![⟨(-82709005 : ℚ) / 288230376151711744, (165418007 : ℚ) / 576460752303423488⟩, ⟨(-50776661 : ℚ) / 1152921504606846976, (50776657 : ℚ) / 1152921504606846976⟩, ⟨(-142152353 : ℚ) / 1152921504606846976, (142152339 : ℚ) / 1152921504606846976⟩], ![⟨(-622722017 : ℚ) / 72057594037927936, (9963552273 : ℚ) / 1152921504606846976⟩, ⟨(-1536561717 : ℚ) / 1152921504606846976, (1536561713 : ℚ) / 1152921504606846976⟩, ⟨(-68954979 : ℚ) / 18014398509481984, (4413118649 : ℚ) / 1152921504606846976⟩]]

def state48 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state48, box48⟩

end ABCFlow.Leg6Tangent.Q2
