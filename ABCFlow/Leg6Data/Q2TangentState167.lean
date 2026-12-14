/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State167
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box167 : Fin 2 → JetChecker.Box := ![![⟨(-2185744002193 : ℚ) / 1152921504606846976, (2185744008281 : ℚ) / 1152921504606846976⟩, ⟨(-1087194609443 : ℚ) / 1152921504606846976, (543597304761 : ℚ) / 576460752303423488⟩, ⟨(-517291729527 : ℚ) / 1152921504606846976, (517291729515 : ℚ) / 1152921504606846976⟩], ![⟨(-21141506317205 : ℚ) / 1152921504606846976, (10570753160445 : ℚ) / 576460752303423488⟩, ⟨(-5821113648793 : ℚ) / 1152921504606846976, (2910556824423 : ℚ) / 576460752303423488⟩, ⟨(-2558684788407 : ℚ) / 1152921504606846976, (1279342394203 : ℚ) / 576460752303423488⟩]]

def state167 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state167, box167⟩

end ABCFlow.Leg6Tangent.Q2
