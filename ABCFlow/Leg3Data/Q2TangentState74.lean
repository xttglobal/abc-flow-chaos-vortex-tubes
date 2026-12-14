/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2State74
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def box74 : Fin 2 → JetChecker.Box := ![![⟨(-12653109237 : ℚ) / 576460752303423488, (12653108849 : ℚ) / 576460752303423488⟩, ⟨(-7328950151 : ℚ) / 288230376151711744, (3664475073 : ℚ) / 144115188075855872⟩, ⟨(-24430419309 : ℚ) / 1152921504606846976, (1526901207 : ℚ) / 72057594037927936⟩], ![⟨(-135566775449 : ℚ) / 576460752303423488, (271133550987 : ℚ) / 1152921504606846976⟩, ⟨(-264572485107 : ℚ) / 1152921504606846976, (33071560637 : ℚ) / 144115188075855872⟩, ⟨(-54775480503 : ℚ) / 288230376151711744, (109550961007 : ℚ) / 576460752303423488⟩]]

def state74 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q2.state74, box74⟩

end ABCFlow.Leg3Tangent.Q2
