/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State13
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box13 : Fin 2 → JetChecker.Box := ![![⟨(-30035 : ℚ) / 144115188075855872, (60069 : ℚ) / 288230376151711744⟩, ⟨(-182583 : ℚ) / 576460752303423488, (365173 : ℚ) / 1152921504606846976⟩, ⟨(-110955 : ℚ) / 1152921504606846976, (110953 : ℚ) / 1152921504606846976⟩], ![⟨(-297305 : ℚ) / 144115188075855872, (1189221 : ℚ) / 576460752303423488⟩, ⟨(-3591235 : ℚ) / 1152921504606846976, (3591237 : ℚ) / 1152921504606846976⟩, ⟨(-142689 : ℚ) / 144115188075855872, (1141511 : ℚ) / 1152921504606846976⟩]]

def state13 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state13, box13⟩

end ABCFlow.Leg6Tangent.Q3
