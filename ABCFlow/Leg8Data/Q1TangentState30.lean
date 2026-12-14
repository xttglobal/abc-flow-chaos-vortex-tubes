/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1State30
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def box30 : Fin 2 → JetChecker.Box := ![![⟨(-4984141 : ℚ) / 1152921504606846976, (2492073 : ℚ) / 576460752303423488⟩, ⟨(-3408547 : ℚ) / 1152921504606846976, (3408543 : ℚ) / 1152921504606846976⟩, ⟨(-422393 : ℚ) / 576460752303423488, (844787 : ℚ) / 1152921504606846976⟩], ![⟨(-470106771 : ℚ) / 576460752303423488, (470106777 : ℚ) / 576460752303423488⟩, ⟨(-610138345 : ℚ) / 1152921504606846976, (305069177 : ℚ) / 576460752303423488⟩, ⟨(-114628255 : ℚ) / 1152921504606846976, (114628255 : ℚ) / 1152921504606846976⟩]]

def state30 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q1.state30, box30⟩

end ABCFlow.Leg8Tangent.Q1
