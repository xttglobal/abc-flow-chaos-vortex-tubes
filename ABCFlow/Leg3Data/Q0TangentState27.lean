/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0State27
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def box27 : Fin 2 → JetChecker.Box := ![![⟨(-549111 : ℚ) / 288230376151711744, (68639 : ℚ) / 36028797018963968⟩, ⟨(-829023 : ℚ) / 576460752303423488, (1658035 : ℚ) / 1152921504606846976⟩, ⟨(-86207 : ℚ) / 288230376151711744, (86207 : ℚ) / 288230376151711744⟩], ![⟨(-545840503 : ℚ) / 1152921504606846976, (545840513 : ℚ) / 1152921504606846976⟩, ⟨(-405603203 : ℚ) / 1152921504606846976, (25350201 : ℚ) / 72057594037927936⟩, ⟨(-4416341 : ℚ) / 72057594037927936, (70661457 : ℚ) / 1152921504606846976⟩]]

def state27 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q0.state27, box27⟩

end ABCFlow.Leg3Tangent.Q0
