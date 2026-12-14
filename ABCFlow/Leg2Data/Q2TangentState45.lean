/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2State45
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def box45 : Fin 2 → JetChecker.Box := ![![⟨(-132475555 : ℚ) / 1152921504606846976, (66237897 : ℚ) / 576460752303423488⟩, ⟨(-27393115 : ℚ) / 1152921504606846976, (27393123 : ℚ) / 1152921504606846976⟩, ⟨(-20824585 : ℚ) / 1152921504606846976, (10412293 : ℚ) / 576460752303423488⟩], ![⟨(-15340900443 : ℚ) / 1152921504606846976, (7670450215 : ℚ) / 576460752303423488⟩, ⟨(-688274585 : ℚ) / 576460752303423488, (1376549165 : ℚ) / 1152921504606846976⟩, ⟨(-627615699 : ℚ) / 1152921504606846976, (313807849 : ℚ) / 576460752303423488⟩]]

def state45 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q2.state45, box45⟩

end ABCFlow.Leg2Tangent.Q2
