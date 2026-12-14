/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0State61
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def box61 : Fin 2 → JetChecker.Box := ![![⟨(-92800397 : ℚ) / 18014398509481984, (5939224763 : ℚ) / 1152921504606846976⟩, ⟨(-3128205943 : ℚ) / 1152921504606846976, (3128205939 : ℚ) / 1152921504606846976⟩, ⟨(-1843050447 : ℚ) / 576460752303423488, (3686100897 : ℚ) / 1152921504606846976⟩], ![⟨(-178127328371 : ℚ) / 1152921504606846976, (178127328835 : ℚ) / 1152921504606846976⟩, ⟨(-30618526387 : ℚ) / 1152921504606846976, (15309263191 : ℚ) / 576460752303423488⟩, ⟨(-1107467933 : ℚ) / 36028797018963968, (35438973857 : ℚ) / 1152921504606846976⟩]]

def state61 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q0.state61, box61⟩

end ABCFlow.Leg2Tangent.Q0
