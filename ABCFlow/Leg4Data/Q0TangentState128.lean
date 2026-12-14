/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0State128
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def box128 : Fin 2 → JetChecker.Box := ![![⟨(-1423280082001 : ℚ) / 288230376151711744, (5693120325793 : ℚ) / 1152921504606846976⟩, ⟨(-766692981237 : ℚ) / 1152921504606846976, (191673245317 : ℚ) / 288230376151711744⟩, ⟨(-217740922507 : ℚ) / 1152921504606846976, (217740922523 : ℚ) / 1152921504606846976⟩], ![⟨(-19315715527663 : ℚ) / 576460752303423488, (2414464440909 : ℚ) / 72057594037927936⟩, ⟨(-1271522824969 : ℚ) / 288230376151711744, (1271522824957 : ℚ) / 288230376151711744⟩, ⟨(-1418995280529 : ℚ) / 1152921504606846976, (1418995280499 : ℚ) / 1152921504606846976⟩]]

def state128 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q0.state128, box128⟩

end ABCFlow.Leg4Tangent.Q0
