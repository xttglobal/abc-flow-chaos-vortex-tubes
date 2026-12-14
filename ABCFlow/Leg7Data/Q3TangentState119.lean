/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3State119
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def box119 : Fin 2 → JetChecker.Box := ![![⟨(-1114295241543 : ℚ) / 576460752303423488, (278573810349 : ℚ) / 144115188075855872⟩, ⟨(-1359752589997 : ℚ) / 1152921504606846976, (679876295007 : ℚ) / 576460752303423488⟩, ⟨(-286584082809 : ℚ) / 576460752303423488, (573168165623 : ℚ) / 1152921504606846976⟩], ![⟨(-7206456305767 : ℚ) / 576460752303423488, (14412912612421 : ℚ) / 1152921504606846976⟩, ⟨(-4286607635923 : ℚ) / 576460752303423488, (2143303817977 : ℚ) / 288230376151711744⟩, ⟨(-1777406561229 : ℚ) / 576460752303423488, (1777406561255 : ℚ) / 576460752303423488⟩]]

def state119 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q3.state119, box119⟩

end ABCFlow.Leg7Tangent.Q3
