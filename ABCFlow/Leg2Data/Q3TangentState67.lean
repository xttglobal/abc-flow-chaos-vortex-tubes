/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3State67
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def box67 : Fin 2 → JetChecker.Box := ![![⟨(-5894922401 : ℚ) / 576460752303423488, (11789844791 : ℚ) / 1152921504606846976⟩, ⟨(-13358698607 : ℚ) / 1152921504606846976, (13358698607 : ℚ) / 1152921504606846976⟩, ⟨(-12143767037 : ℚ) / 1152921504606846976, (12143767041 : ℚ) / 1152921504606846976⟩], ![⟨(-193035641995 : ℚ) / 1152921504606846976, (12064727553 : ℚ) / 72057594037927936⟩, ⟨(-115013512121 : ℚ) / 1152921504606846976, (115013512119 : ℚ) / 1152921504606846976⟩, ⟨(-103944117811 : ℚ) / 1152921504606846976, (103944117809 : ℚ) / 1152921504606846976⟩]]

def state67 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q3.state67, box67⟩

end ABCFlow.Leg2Tangent.Q3
