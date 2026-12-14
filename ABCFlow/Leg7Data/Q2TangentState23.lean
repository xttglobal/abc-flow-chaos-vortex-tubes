/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2State23
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def box23 : Fin 2 → JetChecker.Box := ![![⟨(-586941 : ℚ) / 576460752303423488, (1173889 : ℚ) / 1152921504606846976⟩, ⟨(-946411 : ℚ) / 1152921504606846976, (946425 : ℚ) / 1152921504606846976⟩, ⟨(-186449 : ℚ) / 1152921504606846976, (11653 : ℚ) / 72057594037927936⟩], ![⟨(-260163209 : ℚ) / 1152921504606846976, (16260201 : ℚ) / 72057594037927936⟩, ⟨(-3278997 : ℚ) / 18014398509481984, (52463955 : ℚ) / 288230376151711744⟩, ⟨(-9739611 : ℚ) / 288230376151711744, (38958443 : ℚ) / 1152921504606846976⟩]]

def state23 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q2.state23, box23⟩

end ABCFlow.Leg7Tangent.Q2
