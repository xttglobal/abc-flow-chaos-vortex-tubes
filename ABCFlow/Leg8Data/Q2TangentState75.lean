/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2State75
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def box75 : Fin 2 → JetChecker.Box := ![![⟨(-44581058865 : ℚ) / 1152921504606846976, (44581058347 : ℚ) / 1152921504606846976⟩, ⟨(-5331847083 : ℚ) / 144115188075855872, (21327388325 : ℚ) / 576460752303423488⟩, ⟨(-40966555683 : ℚ) / 1152921504606846976, (40966555681 : ℚ) / 1152921504606846976⟩], ![⟨(-365595944853 : ℚ) / 1152921504606846976, (45699493085 : ℚ) / 144115188075855872⟩, ⟨(-310730052527 : ℚ) / 1152921504606846976, (77682513129 : ℚ) / 288230376151711744⟩, ⟨(-74192206643 : ℚ) / 288230376151711744, (296768826565 : ℚ) / 1152921504606846976⟩]]

def state75 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q2.state75, box75⟩

end ABCFlow.Leg8Tangent.Q2
