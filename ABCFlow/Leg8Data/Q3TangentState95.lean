/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3State95
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def box95 : Fin 2 → JetChecker.Box := ![![⟨(-393715797329 : ℚ) / 576460752303423488, (393715797741 : ℚ) / 576460752303423488⟩, ⟨(-22761756789 : ℚ) / 288230376151711744, (91047027163 : ℚ) / 1152921504606846976⟩, ⟨(-67418660263 : ℚ) / 1152921504606846976, (67418660257 : ℚ) / 1152921504606846976⟩], ![⟨(-5913621017605 : ℚ) / 1152921504606846976, (2956810509479 : ℚ) / 576460752303423488⟩, ⟨(-322376505983 : ℚ) / 576460752303423488, (644753011961 : ℚ) / 1152921504606846976⟩, ⟨(-470871209081 : ℚ) / 1152921504606846976, (470871209087 : ℚ) / 1152921504606846976⟩]]

def state95 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q3.state95, box95⟩

end ABCFlow.Leg8Tangent.Q3
