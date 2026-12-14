/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0State38
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def box38 : Fin 2 → JetChecker.Box := ![![⟨(-2009549 : ℚ) / 72057594037927936, (32152683 : ℚ) / 1152921504606846976⟩, ⟨(-11580363 : ℚ) / 1152921504606846976, (11580323 : ℚ) / 1152921504606846976⟩, ⟨(-2550621 : ℚ) / 576460752303423488, (2550621 : ℚ) / 576460752303423488⟩], ![⟨(-294709313 : ℚ) / 72057594037927936, (1178837253 : ℚ) / 288230376151711744⟩, ⟨(-653440091 : ℚ) / 576460752303423488, (1306880187 : ℚ) / 1152921504606846976⟩, ⟨(-182514177 : ℚ) / 576460752303423488, (182514177 : ℚ) / 576460752303423488⟩]]

def state38 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q0.state38, box38⟩

end ABCFlow.Leg7Tangent.Q0
