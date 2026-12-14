/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State58
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box58 : Fin 2 → JetChecker.Box := ![![⟨(-1475844293 : ℚ) / 1152921504606846976, (368961069 : ℚ) / 288230376151711744⟩, ⟨(-71257305 : ℚ) / 1152921504606846976, (71257301 : ℚ) / 1152921504606846976⟩, ⟨(-74955635 : ℚ) / 1152921504606846976, (37477815 : ℚ) / 576460752303423488⟩], ![⟨(-44530098607 : ℚ) / 1152921504606846976, (11132524627 : ℚ) / 288230376151711744⟩, ⟨(-2018214751 : ℚ) / 1152921504606846976, (2018214759 : ℚ) / 1152921504606846976⟩, ⟨(-67631479 : ℚ) / 36028797018963968, (541051833 : ℚ) / 288230376151711744⟩]]

def state58 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state58, box58⟩

end ABCFlow.Leg6Tangent.Q1
