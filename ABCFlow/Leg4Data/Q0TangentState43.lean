/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0State43
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def box43 : Fin 2 → JetChecker.Box := ![![⟨(-74445081 : ℚ) / 1152921504606846976, (74444941 : ℚ) / 1152921504606846976⟩, ⟨(-16451567 : ℚ) / 1152921504606846976, (4112887 : ℚ) / 288230376151711744⟩, ⟨(-11074827 : ℚ) / 1152921504606846976, (5537413 : ℚ) / 576460752303423488⟩], ![⟨(-10844642139 : ℚ) / 1152921504606846976, (10844642075 : ℚ) / 1152921504606846976⟩, ⟨(-624261561 : ℚ) / 576460752303423488, (1248523115 : ℚ) / 1152921504606846976⟩, ⟨(-486353117 : ℚ) / 1152921504606846976, (121588279 : ℚ) / 288230376151711744⟩]]

def state43 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q0.state43, box43⟩

end ABCFlow.Leg4Tangent.Q0
