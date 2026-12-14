/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0State104
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def box104 : Fin 2 → JetChecker.Box := ![![⟨(-764808701739 : ℚ) / 1152921504606846976, (764808697813 : ℚ) / 1152921504606846976⟩, ⟨(-148930498019 : ℚ) / 576460752303423488, (148930498019 : ℚ) / 576460752303423488⟩, ⟨(-15627655497 : ℚ) / 144115188075855872, (62510621985 : ℚ) / 576460752303423488⟩], ![⟨(-1471194548119 : ℚ) / 288230376151711744, (2942389096359 : ℚ) / 576460752303423488⟩, ⟨(-1988172701857 : ℚ) / 1152921504606846976, (497043175459 : ℚ) / 288230376151711744⟩, ⟨(-49142446975 : ℚ) / 72057594037927936, (786279151609 : ℚ) / 1152921504606846976⟩]]

def state104 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q0.state104, box104⟩

end ABCFlow.Leg7Tangent.Q0
