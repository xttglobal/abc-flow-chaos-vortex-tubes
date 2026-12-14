/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1State51
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def box51 : Fin 2 → JetChecker.Box := ![![⟨(-236473557 : ℚ) / 576460752303423488, (118236895 : ℚ) / 288230376151711744⟩, ⟨(-1770577 : ℚ) / 18014398509481984, (1770577 : ℚ) / 18014398509481984⟩, ⟨(-99005125 : ℚ) / 1152921504606846976, (99005127 : ℚ) / 1152921504606846976⟩], ![⟨(-1317146369 : ℚ) / 36028797018963968, (42148684287 : ℚ) / 1152921504606846976⟩, ⟨(-608777761 : ℚ) / 288230376151711744, (2435111049 : ℚ) / 1152921504606846976⟩, ⟨(-50157773 : ℚ) / 36028797018963968, (1605048735 : ℚ) / 1152921504606846976⟩]]

def state51 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q1.state51, box51⟩

end ABCFlow.Leg3Tangent.Q1
