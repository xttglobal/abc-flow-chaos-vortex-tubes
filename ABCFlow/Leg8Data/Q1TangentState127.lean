/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1State127
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def box127 : Fin 2 → JetChecker.Box := ![![⟨(-6626397935169 : ℚ) / 1152921504606846976, (6626397935311 : ℚ) / 1152921504606846976⟩, ⟨(-431070736189 : ℚ) / 576460752303423488, (862141472385 : ℚ) / 1152921504606846976⟩, ⟨(-929350175 : ℚ) / 4503599627370496, (237913644803 : ℚ) / 1152921504606846976⟩], ![⟨(-20037878413265 : ℚ) / 576460752303423488, (40075756827761 : ℚ) / 1152921504606846976⟩, ⟨(-5113129501889 : ℚ) / 1152921504606846976, (2556564750951 : ℚ) / 576460752303423488⟩, ⟨(-347133573131 : ℚ) / 288230376151711744, (1388534292535 : ℚ) / 1152921504606846976⟩]]

def state127 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q1.state127, box127⟩

end ABCFlow.Leg8Tangent.Q1
