/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0State27
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def box27 : Fin 2 → JetChecker.Box := ![![⟨(-676405 : ℚ) / 288230376151711744, (169101 : ℚ) / 72057594037927936⟩, ⟨(-2047027 : ℚ) / 1152921504606846976, (2047021 : ℚ) / 1152921504606846976⟩, ⟨(-426511 : ℚ) / 1152921504606846976, (26657 : ℚ) / 72057594037927936⟩], ![⟨(-547464075 : ℚ) / 1152921504606846976, (547464101 : ℚ) / 1152921504606846976⟩, ⟨(-407917305 : ℚ) / 1152921504606846976, (407917323 : ℚ) / 1152921504606846976⟩, ⟨(-4460949 : ℚ) / 72057594037927936, (71375185 : ℚ) / 1152921504606846976⟩]]

def state27 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q0.state27, box27⟩

end ABCFlow.Leg8Tangent.Q0
