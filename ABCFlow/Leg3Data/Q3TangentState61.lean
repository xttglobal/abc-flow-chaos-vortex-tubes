/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3State61
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def box61 : Fin 2 → JetChecker.Box := ![![⟨(-1355535847 : ℚ) / 288230376151711744, (2711072149 : ℚ) / 576460752303423488⟩, ⟨(-1415111251 : ℚ) / 576460752303423488, (1415111253 : ℚ) / 576460752303423488⟩, ⟨(-821718709 : ℚ) / 288230376151711744, (3286874833 : ℚ) / 1152921504606846976⟩], ![⟨(-178905840319 : ℚ) / 1152921504606846976, (89452919071 : ℚ) / 576460752303423488⟩, ⟨(-29799927477 : ℚ) / 1152921504606846976, (29799927465 : ℚ) / 1152921504606846976⟩, ⟨(-16998850445 : ℚ) / 576460752303423488, (16998850443 : ℚ) / 576460752303423488⟩]]

def state61 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q3.state61, box61⟩

end ABCFlow.Leg3Tangent.Q3
