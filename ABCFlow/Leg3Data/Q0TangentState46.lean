/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0State46
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def box46 : Fin 2 → JetChecker.Box := ![![⟨(-152378165 : ℚ) / 1152921504606846976, (152378087 : ℚ) / 1152921504606846976⟩, ⟨(-15499199 : ℚ) / 576460752303423488, (15499195 : ℚ) / 576460752303423488⟩, ⟨(-24424965 : ℚ) / 1152921504606846976, (24424967 : ℚ) / 1152921504606846976⟩], ![⟨(-9051610235 : ℚ) / 576460752303423488, (9051610373 : ℚ) / 576460752303423488⟩, ⟨(-1445319811 : ℚ) / 1152921504606846976, (1445319827 : ℚ) / 1152921504606846976⟩, ⟨(-695556385 : ℚ) / 1152921504606846976, (695556387 : ℚ) / 1152921504606846976⟩]]

def state46 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q0.state46, box46⟩

end ABCFlow.Leg3Tangent.Q0
