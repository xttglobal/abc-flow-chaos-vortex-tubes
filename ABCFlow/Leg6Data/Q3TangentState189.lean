/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State189
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box189 : Fin 2 → JetChecker.Box := ![![⟨(-22816302745665 : ℚ) / 1152921504606846976, (5704075685881 : ℚ) / 288230376151711744⟩, ⟨(-2630400313531 : ℚ) / 1152921504606846976, (657600078377 : ℚ) / 288230376151711744⟩, ⟨(-1556384989453 : ℚ) / 1152921504606846976, (778192494735 : ℚ) / 576460752303423488⟩], ![⟨(-62400530938503 : ℚ) / 576460752303423488, (124801061876543 : ℚ) / 1152921504606846976⟩, ⟨(-13117912479353 : ℚ) / 1152921504606846976, (6558956239675 : ℚ) / 576460752303423488⟩, ⟨(-7641562590481 : ℚ) / 1152921504606846976, (1910390647619 : ℚ) / 288230376151711744⟩]]

def state189 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state189, box189⟩

end ABCFlow.Leg6Tangent.Q3
