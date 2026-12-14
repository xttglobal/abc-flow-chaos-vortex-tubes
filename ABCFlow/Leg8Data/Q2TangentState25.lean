/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2State25
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def box25 : Fin 2 → JetChecker.Box := ![![⟨(-904763 : ℚ) / 576460752303423488, (1809523 : ℚ) / 1152921504606846976⟩, ⟨(-1430561 : ℚ) / 1152921504606846976, (1430551 : ℚ) / 1152921504606846976⟩, ⟨(-277267 : ℚ) / 1152921504606846976, (69317 : ℚ) / 288230376151711744⟩], ![⟨(-378037915 : ℚ) / 1152921504606846976, (378037927 : ℚ) / 1152921504606846976⟩, ⟨(-297692005 : ℚ) / 1152921504606846976, (148845995 : ℚ) / 576460752303423488⟩, ⟨(-25763001 : ℚ) / 576460752303423488, (12881501 : ℚ) / 288230376151711744⟩]]

def state25 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q2.state25, box25⟩

end ABCFlow.Leg8Tangent.Q2
