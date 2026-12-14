/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State12
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box12 : Fin 2 → JetChecker.Box := ![![⟨(-192349 : ℚ) / 1152921504606846976, (96175 : ℚ) / 576460752303423488⟩, ⟨(-283005 : ℚ) / 1152921504606846976, (141501 : ℚ) / 576460752303423488⟩, ⟨(-90711 : ℚ) / 1152921504606846976, (90711 : ℚ) / 1152921504606846976⟩], ![⟨(-234271 : ℚ) / 144115188075855872, (937081 : ℚ) / 576460752303423488⟩, ⟨(-1372727 : ℚ) / 576460752303423488, (686365 : ℚ) / 288230376151711744⟩, ⟨(-910217 : ℚ) / 1152921504606846976, (910217 : ℚ) / 1152921504606846976⟩]]

def state12 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state12, box12⟩

end ABCFlow.Leg6Tangent.Q1
