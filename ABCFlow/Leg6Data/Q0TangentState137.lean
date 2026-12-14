/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State137
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box137 : Fin 2 → JetChecker.Box := ![![⟨(-6949944881 : ℚ) / 18014398509481984, (222398237061 : ℚ) / 576460752303423488⟩, ⟨(-145179073097 : ℚ) / 1152921504606846976, (145179073297 : ℚ) / 1152921504606846976⟩, ⟨(-73693675025 : ℚ) / 576460752303423488, (147387350059 : ℚ) / 1152921504606846976⟩], ![⟨(-5459803914749 : ℚ) / 1152921504606846976, (2729901957227 : ℚ) / 576460752303423488⟩, ⟨(-1100725816213 : ℚ) / 1152921504606846976, (550362908105 : ℚ) / 576460752303423488⟩, ⟨(-462355828657 : ℚ) / 576460752303423488, (28897239291 : ℚ) / 36028797018963968⟩]]

def state137 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state137, box137⟩

end ABCFlow.Leg6Tangent.Q0
