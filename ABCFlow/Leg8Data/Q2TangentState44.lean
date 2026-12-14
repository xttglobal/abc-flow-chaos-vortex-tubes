/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2State44
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def box44 : Fin 2 → JetChecker.Box := ![![⟨(-123529517 : ℚ) / 1152921504606846976, (61764679 : ℚ) / 576460752303423488⟩, ⟨(-1675703 : ℚ) / 72057594037927936, (6702809 : ℚ) / 288230376151711744⟩, ⟨(-2405933 : ℚ) / 144115188075855872, (19247463 : ℚ) / 1152921504606846976⟩], ![⟨(-1633912657 : ℚ) / 144115188075855872, (13071301205 : ℚ) / 1152921504606846976⟩, ⟨(-682496541 : ℚ) / 576460752303423488, (682496533 : ℚ) / 576460752303423488⟩, ⟨(-582426197 : ℚ) / 1152921504606846976, (291213099 : ℚ) / 576460752303423488⟩]]

def state44 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q2.state44, box44⟩

end ABCFlow.Leg8Tangent.Q2
