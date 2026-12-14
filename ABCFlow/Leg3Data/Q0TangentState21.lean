/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0State21
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def box21 : Fin 2 → JetChecker.Box := ![![⟨(-708185 : ℚ) / 1152921504606846976, (22131 : ℚ) / 36028797018963968⟩, ⟨(-287509 : ℚ) / 576460752303423488, (143753 : ℚ) / 288230376151711744⟩, ⟨(-29551 : ℚ) / 288230376151711744, (29551 : ℚ) / 288230376151711744⟩], ![⟨(-2933731 : ℚ) / 18014398509481984, (46939697 : ℚ) / 288230376151711744⟩, ⟨(-152622053 : ℚ) / 1152921504606846976, (152622059 : ℚ) / 1152921504606846976⟩, ⟨(-29682883 : ℚ) / 1152921504606846976, (7420721 : ℚ) / 288230376151711744⟩]]

def state21 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q0.state21, box21⟩

end ABCFlow.Leg3Tangent.Q0
