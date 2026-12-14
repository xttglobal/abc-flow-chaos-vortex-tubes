/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State85
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box85 : Fin 2 → JetChecker.Box := ![![⟨(-655126105 : ℚ) / 144115188075855872, (5241008739 : ℚ) / 1152921504606846976⟩, ⟨(-1113650671 : ℚ) / 288230376151711744, (4454602685 : ℚ) / 1152921504606846976⟩, ⟨(-1330737777 : ℚ) / 1152921504606846976, (665368889 : ℚ) / 576460752303423488⟩], ![⟨(-24597972807 : ℚ) / 288230376151711744, (49195945627 : ℚ) / 576460752303423488⟩, ⟨(-71141832021 : ℚ) / 1152921504606846976, (4446364501 : ℚ) / 72057594037927936⟩, ⟨(-21279694247 : ℚ) / 1152921504606846976, (21279694249 : ℚ) / 1152921504606846976⟩]]

def state85 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state85, box85⟩

end ABCFlow.Leg6Tangent.Q3
