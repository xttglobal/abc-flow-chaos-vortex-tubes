/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2State61
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def box61 : Fin 2 → JetChecker.Box := ![![⟨(-7367868433 : ℚ) / 1152921504606846976, (3683933439 : ℚ) / 576460752303423488⟩, ⟨(-495775931 : ℚ) / 144115188075855872, (3966207441 : ℚ) / 1152921504606846976⟩, ⟨(-288332245 : ℚ) / 72057594037927936, (4613315917 : ℚ) / 1152921504606846976⟩], ![⟨(-186092122911 : ℚ) / 1152921504606846976, (186092122409 : ℚ) / 1152921504606846976⟩, ⟨(-8403931009 : ℚ) / 288230376151711744, (33615724029 : ℚ) / 1152921504606846976⟩, ⟨(-38431244703 : ℚ) / 1152921504606846976, (19215622351 : ℚ) / 576460752303423488⟩]]

def state61 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q2.state61, box61⟩

end ABCFlow.Leg8Tangent.Q2
