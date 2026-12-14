/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3State45
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def box45 : Fin 2 → JetChecker.Box := ![![⟨(-132528121 : ℚ) / 1152921504606846976, (132528119 : ℚ) / 1152921504606846976⟩, ⟨(-27412917 : ℚ) / 1152921504606846976, (27412919 : ℚ) / 1152921504606846976⟩, ⟨(-10417625 : ℚ) / 576460752303423488, (20835249 : ℚ) / 1152921504606846976⟩], ![⟨(-7673752235 : ℚ) / 576460752303423488, (15347504283 : ℚ) / 1152921504606846976⟩, ⟨(-689375575 : ℚ) / 576460752303423488, (344687785 : ℚ) / 288230376151711744⟩, ⟨(-157137257 : ℚ) / 288230376151711744, (628549027 : ℚ) / 1152921504606846976⟩]]

def state45 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q3.state45, box45⟩

end ABCFlow.Leg2Tangent.Q3
