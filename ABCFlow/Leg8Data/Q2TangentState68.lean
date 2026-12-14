/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2State68
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def box68 : Fin 2 → JetChecker.Box := ![![⟨(-3944134329 : ℚ) / 288230376151711744, (15776536273 : ℚ) / 1152921504606846976⟩, ⟨(-19929680801 : ℚ) / 1152921504606846976, (9964840395 : ℚ) / 576460752303423488⟩, ⟨(-18184084385 : ℚ) / 1152921504606846976, (9092042191 : ℚ) / 576460752303423488⟩], ![⟨(-50295778225 : ℚ) / 288230376151711744, (201183112561 : ℚ) / 1152921504606846976⟩, ⟨(-18360885611 : ℚ) / 144115188075855872, (146887084881 : ℚ) / 1152921504606846976⟩, ⟨(-133214127533 : ℚ) / 1152921504606846976, (133214127529 : ℚ) / 1152921504606846976⟩]]

def state68 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q2.state68, box68⟩

end ABCFlow.Leg8Tangent.Q2
