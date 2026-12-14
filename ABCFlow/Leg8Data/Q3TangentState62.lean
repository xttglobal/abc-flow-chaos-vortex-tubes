/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3State62
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def box62 : Fin 2 → JetChecker.Box := ![![⟨(-9028260797 : ℚ) / 1152921504606846976, (2257065319 : ℚ) / 288230376151711744⟩, ⟨(-5388442723 : ℚ) / 1152921504606846976, (5388442729 : ℚ) / 1152921504606846976⟩, ⟨(-1586486247 : ℚ) / 288230376151711744, (6345944987 : ℚ) / 1152921504606846976⟩], ![⟨(-200871561935 : ℚ) / 1152921504606846976, (200871562685 : ℚ) / 1152921504606846976⟩, ⟨(-44030942761 : ℚ) / 1152921504606846976, (22015471383 : ℚ) / 576460752303423488⟩, ⟨(-51140023095 : ℚ) / 1152921504606846976, (6392502887 : ℚ) / 144115188075855872⟩]]

def state62 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q3.state62, box62⟩

end ABCFlow.Leg8Tangent.Q3
