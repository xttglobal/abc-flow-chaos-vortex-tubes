/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3State103
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def box103 : Fin 2 → JetChecker.Box := ![![⟨(-237804545113 : ℚ) / 576460752303423488, (237804545121 : ℚ) / 576460752303423488⟩, ⟨(-185213894375 : ℚ) / 1152921504606846976, (185213894373 : ℚ) / 1152921504606846976⟩, ⟨(-78706175139 : ℚ) / 1152921504606846976, (39353087571 : ℚ) / 576460752303423488⟩], ![⟨(-2028895722119 : ℚ) / 576460752303423488, (2028895721149 : ℚ) / 576460752303423488⟩, ⟨(-1364655654711 : ℚ) / 1152921504606846976, (341163913681 : ℚ) / 288230376151711744⟩, ⟨(-546968664675 : ℚ) / 1152921504606846976, (136742166167 : ℚ) / 288230376151711744⟩]]

def state103 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q3.state103, box103⟩

end ABCFlow.Leg2Tangent.Q3
