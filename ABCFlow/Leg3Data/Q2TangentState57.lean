/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2State57
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def box57 : Fin 2 → JetChecker.Box := ![![⟨(-534129989 : ℚ) / 288230376151711744, (2136518349 : ℚ) / 1152921504606846976⟩, ⟨(-895660763 : ℚ) / 1152921504606846976, (223915189 : ℚ) / 288230376151711744⟩, ⟨(-749057645 : ℚ) / 1152921504606846976, (749057645 : ℚ) / 1152921504606846976⟩], ![⟨(-55809297985 : ℚ) / 576460752303423488, (55809298083 : ℚ) / 576460752303423488⟩, ⟨(-10828643659 : ℚ) / 1152921504606846976, (10828643653 : ℚ) / 1152921504606846976⟩, ⟨(-8616955501 : ℚ) / 1152921504606846976, (4308477751 : ℚ) / 576460752303423488⟩]]

def state57 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q2.state57, box57⟩

end ABCFlow.Leg3Tangent.Q2
