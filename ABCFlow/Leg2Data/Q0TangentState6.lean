/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0State6
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def box6 : Fin 2 → JetChecker.Box := ![![⟨(-46207 : ℚ) / 1152921504606846976, (23105 : ℚ) / 576460752303423488⟩, ⟨(-36253 : ℚ) / 1152921504606846976, (9063 : ℚ) / 288230376151711744⟩, ⟨(-39045 : ℚ) / 1152921504606846976, (9761 : ℚ) / 288230376151711744⟩], ![⟨(-11371495 : ℚ) / 1152921504606846976, (11371495 : ℚ) / 1152921504606846976⟩, ⟨(-2243329 : ℚ) / 288230376151711744, (8973317 : ℚ) / 1152921504606846976⟩, ⟨(-4838183 : ℚ) / 576460752303423488, (4838183 : ℚ) / 576460752303423488⟩]]

def state6 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q0.state6, box6⟩

end ABCFlow.Leg2Tangent.Q0
