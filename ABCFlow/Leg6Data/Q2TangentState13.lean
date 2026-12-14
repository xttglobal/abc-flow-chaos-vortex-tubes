/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State13
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box13 : Fin 2 → JetChecker.Box := ![![⟨(-120141 : ℚ) / 576460752303423488, (120141 : ℚ) / 576460752303423488⟩, ⟨(-91293 : ℚ) / 288230376151711744, (182585 : ℚ) / 576460752303423488⟩, ⟨(-27739 : ℚ) / 288230376151711744, (27739 : ℚ) / 288230376151711744⟩], ![⟨(-2378469 : ℚ) / 1152921504606846976, (1189237 : ℚ) / 576460752303423488⟩, ⟨(-1795617 : ℚ) / 576460752303423488, (56113 : ℚ) / 18014398509481984⟩, ⟨(-1141509 : ℚ) / 1152921504606846976, (1141509 : ℚ) / 1152921504606846976⟩]]

def state13 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state13, box13⟩

end ABCFlow.Leg6Tangent.Q2
