/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3State14
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def box14 : Fin 2 → JetChecker.Box := ![![⟨(-264761 : ℚ) / 1152921504606846976, (264759 : ℚ) / 1152921504606846976⟩, ⟨(-184535 : ℚ) / 1152921504606846976, (184537 : ℚ) / 1152921504606846976⟩, ⟨(-93351 : ℚ) / 1152921504606846976, (46675 : ℚ) / 576460752303423488⟩], ![⟨(-17952787 : ℚ) / 288230376151711744, (71811151 : ℚ) / 1152921504606846976⟩, ⟨(-50184181 : ℚ) / 1152921504606846976, (3136511 : ℚ) / 72057594037927936⟩, ⟨(-6359793 : ℚ) / 288230376151711744, (12719585 : ℚ) / 576460752303423488⟩]]

def state14 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q3.state14, box14⟩

end ABCFlow.Leg3Tangent.Q3
