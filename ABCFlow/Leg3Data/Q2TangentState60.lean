/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2State60
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def box60 : Fin 2 → JetChecker.Box := ![![⟨(-544598547 : ℚ) / 144115188075855872, (2178393131 : ℚ) / 576460752303423488⟩, ⟨(-1101080971 : ℚ) / 576460752303423488, (2202161935 : ℚ) / 1152921504606846976⟩, ⟨(-2280137363 : ℚ) / 1152921504606846976, (570034341 : ℚ) / 288230376151711744⟩], ![⟨(-81453436981 : ℚ) / 576460752303423488, (162906874219 : ℚ) / 1152921504606846976⟩, ⟨(-6007994587 : ℚ) / 288230376151711744, (24031978345 : ℚ) / 1152921504606846976⟩, ⟨(-24407233291 : ℚ) / 1152921504606846976, (6101808323 : ℚ) / 288230376151711744⟩]]

def state60 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q2.state60, box60⟩

end ABCFlow.Leg3Tangent.Q2
