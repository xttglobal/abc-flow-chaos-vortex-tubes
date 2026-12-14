/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0State106
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def box106 : Fin 2 → JetChecker.Box := ![![⟨(-232000451825 : ℚ) / 576460752303423488, (464000903025 : ℚ) / 1152921504606846976⟩, ⟨(-152284111937 : ℚ) / 576460752303423488, (76142055971 : ℚ) / 288230376151711744⟩, ⟨(-10446233075 : ℚ) / 72057594037927936, (41784932299 : ℚ) / 288230376151711744⟩], ![⟨(-3338573496999 : ℚ) / 1152921504606846976, (1669286750195 : ℚ) / 576460752303423488⟩, ⟨(-947428102707 : ℚ) / 576460752303423488, (1894856205415 : ℚ) / 1152921504606846976⟩, ⟨(-15350570841 : ℚ) / 18014398509481984, (245609133457 : ℚ) / 288230376151711744⟩]]

def state106 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q0.state106, box106⟩

end ABCFlow.Leg8Tangent.Q0
