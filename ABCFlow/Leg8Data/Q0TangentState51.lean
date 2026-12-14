/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0State51
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def box51 : Fin 2 → JetChecker.Box := ![![⟨(-300789693 : ℚ) / 576460752303423488, (300789589 : ℚ) / 576460752303423488⟩, ⟨(-18579811 : ℚ) / 144115188075855872, (148638483 : ℚ) / 1152921504606846976⟩, ⟨(-130106137 : ℚ) / 1152921504606846976, (130106137 : ℚ) / 1152921504606846976⟩], ![⟨(-21415320093 : ℚ) / 576460752303423488, (42830641375 : ℚ) / 1152921504606846976⟩, ⟨(-1305527121 : ℚ) / 576460752303423488, (1305527127 : ℚ) / 576460752303423488⟩, ⟨(-871807045 : ℚ) / 576460752303423488, (1743614091 : ℚ) / 1152921504606846976⟩]]

def state51 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q0.state51, box51⟩

end ABCFlow.Leg8Tangent.Q0
