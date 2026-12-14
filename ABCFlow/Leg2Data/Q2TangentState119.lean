/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2State119
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def box119 : Fin 2 → JetChecker.Box := ![![⟨(-212860224183 : ℚ) / 144115188075855872, (1702881794331 : ℚ) / 1152921504606846976⟩, ⟨(-452919697525 : ℚ) / 576460752303423488, (905839395065 : ℚ) / 1152921504606846976⟩, ⟨(-163502580511 : ℚ) / 576460752303423488, (327005161037 : ℚ) / 1152921504606846976⟩], ![⟨(-12056605303815 : ℚ) / 1152921504606846976, (12056605303735 : ℚ) / 1152921504606846976⟩, ⟨(-783335986269 : ℚ) / 144115188075855872, (6266687890171 : ℚ) / 1152921504606846976⟩, ⟨(-1112529589581 : ℚ) / 576460752303423488, (556264794791 : ℚ) / 288230376151711744⟩]]

def state119 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q2.state119, box119⟩

end ABCFlow.Leg2Tangent.Q2
