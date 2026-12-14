/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2State129
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def box129 : Fin 2 → JetChecker.Box := ![![⟨(-8368159247173 : ℚ) / 1152921504606846976, (8368159250545 : ℚ) / 1152921504606846976⟩, ⟨(-1074591706439 : ℚ) / 1152921504606846976, (268647926609 : ℚ) / 288230376151711744⟩, ⟨(-163197754335 : ℚ) / 576460752303423488, (163197754335 : ℚ) / 576460752303423488⟩], ![⟨(-53469346687773 : ℚ) / 1152921504606846976, (26734673345503 : ℚ) / 576460752303423488⟩, ⟨(-6734118655215 : ℚ) / 1152921504606846976, (6734118655261 : ℚ) / 1152921504606846976⟩, ⟨(-1006888158705 : ℚ) / 576460752303423488, (2013776317435 : ℚ) / 1152921504606846976⟩]]

def state129 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q2.state129, box129⟩

end ABCFlow.Leg7Tangent.Q2
