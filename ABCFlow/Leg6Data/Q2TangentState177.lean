/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State177
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box177 : Fin 2 → JetChecker.Box := ![![⟨(-3452350007149 : ℚ) / 1152921504606846976, (3452350009853 : ℚ) / 1152921504606846976⟩, ⟨(-2610463098017 : ℚ) / 1152921504606846976, (1305231549059 : ℚ) / 576460752303423488⟩, ⟨(-2654209436243 : ℚ) / 1152921504606846976, (165888089761 : ℚ) / 72057594037927936⟩], ![⟨(-21687130915731 : ℚ) / 1152921504606846976, (21687130917349 : ℚ) / 1152921504606846976⟩, ⟨(-3300819590195 : ℚ) / 288230376151711744, (13203278360829 : ℚ) / 1152921504606846976⟩, ⟨(-13065257592305 : ℚ) / 1152921504606846976, (13065257592293 : ℚ) / 1152921504606846976⟩]]

def state177 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state177, box177⟩

end ABCFlow.Leg6Tangent.Q2
