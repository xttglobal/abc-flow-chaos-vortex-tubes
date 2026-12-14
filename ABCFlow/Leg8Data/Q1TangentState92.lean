/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1State92
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def box92 : Fin 2 → JetChecker.Box := ![![⟨(-601810479735 : ℚ) / 1152921504606846976, (601810480001 : ℚ) / 1152921504606846976⟩, ⟨(-90953176449 : ℚ) / 1152921504606846976, (710571691 : ℚ) / 9007199254740992⟩, ⟨(-13539001229 : ℚ) / 288230376151711744, (54156004919 : ℚ) / 1152921504606846976⟩], ![⟨(-4522322164741 : ℚ) / 1152921504606846976, (2261161083255 : ℚ) / 576460752303423488⟩, ⟨(-163256401791 : ℚ) / 288230376151711744, (653025607145 : ℚ) / 1152921504606846976⟩, ⟨(-193318056329 : ℚ) / 576460752303423488, (386636112667 : ℚ) / 1152921504606846976⟩]]

def state92 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q1.state92, box92⟩

end ABCFlow.Leg8Tangent.Q1
