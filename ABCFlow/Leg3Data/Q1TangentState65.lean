/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1State65
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def box65 : Fin 2 → JetChecker.Box := ![![⟨(-4756539467 : ℚ) / 576460752303423488, (2378270077 : ℚ) / 288230376151711744⟩, ⟨(-2231042365 : ℚ) / 288230376151711744, (2231042365 : ℚ) / 288230376151711744⟩, ⟨(-7849855913 : ℚ) / 1152921504606846976, (3924927957 : ℚ) / 576460752303423488⟩], ![⟨(-201670576699 : ℚ) / 1152921504606846976, (100835289055 : ℚ) / 576460752303423488⟩, ⟨(-2615433149 : ℚ) / 36028797018963968, (83693860771 : ℚ) / 1152921504606846976⟩, ⟨(-73231208221 : ℚ) / 1152921504606846976, (73231208219 : ℚ) / 1152921504606846976⟩]]

def state65 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q1.state65, box65⟩

end ABCFlow.Leg3Tangent.Q1
