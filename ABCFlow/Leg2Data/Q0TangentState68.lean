/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0State68
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def box68 : Fin 2 → JetChecker.Box := ![![⟨(-3048235315 : ℚ) / 288230376151711744, (12192940835 : ℚ) / 1152921504606846976⟩, ⟨(-3890341225 : ℚ) / 288230376151711744, (15561364893 : ℚ) / 1152921504606846976⟩, ⟨(-3520366851 : ℚ) / 288230376151711744, (14081467407 : ℚ) / 1152921504606846976⟩], ![⟨(-92462883093 : ℚ) / 576460752303423488, (184925766493 : ℚ) / 1152921504606846976⟩, ⟨(-66366319475 : ℚ) / 576460752303423488, (132732638943 : ℚ) / 1152921504606846976⟩, ⟨(-119350261561 : ℚ) / 1152921504606846976, (29837565391 : ℚ) / 288230376151711744⟩]]

def state68 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q0.state68, box68⟩

end ABCFlow.Leg2Tangent.Q0
