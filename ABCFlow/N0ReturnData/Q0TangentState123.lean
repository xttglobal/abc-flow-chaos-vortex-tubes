/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0State123
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def box123 : Fin 2 → JetChecker.Box := ![![⟨(-1789918985927 : ℚ) / 576460752303423488, (3579837971849 : ℚ) / 1152921504606846976⟩, ⟨(-451317857655 : ℚ) / 576460752303423488, (902635715285 : ℚ) / 1152921504606846976⟩, ⟨(-146165869491 : ℚ) / 576460752303423488, (292331738969 : ℚ) / 1152921504606846976⟩], ![⟨(-23196903930593 : ℚ) / 1152921504606846976, (11598451965425 : ℚ) / 576460752303423488⟩, ⟨(-5736360173339 : ℚ) / 1152921504606846976, (5736360173365 : ℚ) / 1152921504606846976⟩, ⟨(-457143100975 : ℚ) / 288230376151711744, (914286201955 : ℚ) / 576460752303423488⟩]]

def state123 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q0.state123, box123⟩

end ABCFlow.N0ReturnTangent.Q0
