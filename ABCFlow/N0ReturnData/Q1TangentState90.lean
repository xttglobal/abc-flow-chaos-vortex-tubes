/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1State90
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def box90 : Fin 2 → JetChecker.Box := ![![⟨(-419794777803 : ℚ) / 1152921504606846976, (26237173683 : ℚ) / 72057594037927936⟩, ⟨(-1198111325 : ℚ) / 18014398509481984, (38339562409 : ℚ) / 576460752303423488⟩, ⟨(-45485848507 : ℚ) / 1152921504606846976, (22742924249 : ℚ) / 576460752303423488⟩], ![⟨(-847432123707 : ℚ) / 288230376151711744, (3389728496355 : ℚ) / 1152921504606846976⟩, ⟨(-147953719771 : ℚ) / 288230376151711744, (591814879071 : ℚ) / 1152921504606846976⟩, ⟨(-175005711807 : ℚ) / 576460752303423488, (350011423625 : ℚ) / 1152921504606846976⟩]]

def state90 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q1.state90, box90⟩

end ABCFlow.N0ReturnTangent.Q1
