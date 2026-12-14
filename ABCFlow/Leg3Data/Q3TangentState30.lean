/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3State30
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def box30 : Fin 2 → JetChecker.Box := ![![⟨(-1009991 : ℚ) / 288230376151711744, (4039971 : ℚ) / 1152921504606846976⟩, ⟨(-2751745 : ℚ) / 1152921504606846976, (2751755 : ℚ) / 1152921504606846976⟩, ⟨(-681843 : ℚ) / 1152921504606846976, (170461 : ℚ) / 288230376151711744⟩], ![⟨(-233982201 : ℚ) / 288230376151711744, (233982197 : ℚ) / 288230376151711744⟩, ⟨(-302209033 : ℚ) / 576460752303423488, (302209019 : ℚ) / 576460752303423488⟩, ⟨(-56593229 : ℚ) / 576460752303423488, (113186457 : ℚ) / 1152921504606846976⟩]]

def state30 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q3.state30, box30⟩

end ABCFlow.Leg3Tangent.Q3
