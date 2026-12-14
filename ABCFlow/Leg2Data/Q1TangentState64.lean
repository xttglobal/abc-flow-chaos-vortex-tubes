/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1State64
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def box64 : Fin 2 → JetChecker.Box := ![![⟨(-9528594671 : ℚ) / 1152921504606846976, (4764296743 : ℚ) / 576460752303423488⟩, ⟨(-1995350699 : ℚ) / 288230376151711744, (7981402793 : ℚ) / 1152921504606846976⟩, ⟨(-7557009339 : ℚ) / 1152921504606846976, (7557009341 : ℚ) / 1152921504606846976⟩], ![⟨(-25309537903 : ℚ) / 144115188075855872, (202476302379 : ℚ) / 1152921504606846976⟩, ⟨(-71262680975 : ℚ) / 1152921504606846976, (71262680971 : ℚ) / 1152921504606846976⟩, ⟨(-33530635119 : ℚ) / 576460752303423488, (67061270239 : ℚ) / 1152921504606846976⟩]]

def state64 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q1.state64, box64⟩

end ABCFlow.Leg2Tangent.Q1
