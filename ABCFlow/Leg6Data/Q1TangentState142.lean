/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State142
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box142 : Fin 2 → JetChecker.Box := ![![⟨(-807587678949 : ℚ) / 1152921504606846976, (12618557517 : ℚ) / 18014398509481984⟩, ⟨(-209647474033 : ℚ) / 1152921504606846976, (52411868535 : ℚ) / 288230376151711744⟩, ⟨(-105723062793 : ℚ) / 576460752303423488, (211446125599 : ℚ) / 1152921504606846976⟩], ![⟨(-4436188589211 : ℚ) / 576460752303423488, (4436188588097 : ℚ) / 576460752303423488⟩, ⟨(-713377514247 : ℚ) / 576460752303423488, (1426755028423 : ℚ) / 1152921504606846976⟩, ⟨(-1328494816145 : ℚ) / 1152921504606846976, (1328494816137 : ℚ) / 1152921504606846976⟩]]

def state142 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state142, box142⟩

end ABCFlow.Leg6Tangent.Q1
