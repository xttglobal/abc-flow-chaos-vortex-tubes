/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State160
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box160 : Fin 2 → JetChecker.Box := ![![⟨(-4131441445373 : ℚ) / 1152921504606846976, (4131441457899 : ℚ) / 1152921504606846976⟩, ⟨(-434239082983 : ℚ) / 1152921504606846976, (217119541519 : ℚ) / 576460752303423488⟩, ⟨(-272771518407 : ℚ) / 1152921504606846976, (136385759201 : ℚ) / 576460752303423488⟩], ![⟨(-41768188418537 : ℚ) / 1152921504606846976, (10442047106529 : ℚ) / 288230376151711744⟩, ⟨(-2491190623015 : ℚ) / 1152921504606846976, (2491190623049 : ℚ) / 1152921504606846976⟩, ⟨(-1442739258857 : ℚ) / 1152921504606846976, (721369629429 : ℚ) / 576460752303423488⟩]]

def state160 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state160, box160⟩

end ABCFlow.Leg6Tangent.Q2
