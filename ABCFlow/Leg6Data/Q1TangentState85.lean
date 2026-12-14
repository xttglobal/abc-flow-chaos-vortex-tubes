/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State85
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box85 : Fin 2 → JetChecker.Box := ![![⟨(-5217433529 : ℚ) / 1152921504606846976, (2608716757 : ℚ) / 576460752303423488⟩, ⟨(-1108455879 : ℚ) / 288230376151711744, (4433823553 : ℚ) / 1152921504606846976⟩, ⟨(-1324563373 : ℚ) / 1152921504606846976, (331140839 : ℚ) / 288230376151711744⟩], ![⟨(-1531607979 : ℚ) / 18014398509481984, (24505727641 : ℚ) / 288230376151711744⟩, ⟨(-17700543885 : ℚ) / 288230376151711744, (70802175519 : ℚ) / 1152921504606846976⟩, ⟨(-21178082849 : ℚ) / 1152921504606846976, (21178082865 : ℚ) / 1152921504606846976⟩]]

def state85 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state85, box85⟩

end ABCFlow.Leg6Tangent.Q1
