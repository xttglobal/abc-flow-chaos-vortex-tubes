/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3State63
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def box63 : Fin 2 → JetChecker.Box := ![![⟨(-11282327709 : ℚ) / 1152921504606846976, (11282327053 : ℚ) / 1152921504606846976⟩, ⟨(-6689630249 : ℚ) / 1152921504606846976, (6689630249 : ℚ) / 1152921504606846976⟩, ⟨(-246812897 : ℚ) / 36028797018963968, (3949006351 : ℚ) / 576460752303423488⟩], ![⟨(-255717403793 : ℚ) / 1152921504606846976, (63929351529 : ℚ) / 288230376151711744⟩, ⟨(-57893235025 : ℚ) / 1152921504606846976, (57893235031 : ℚ) / 1152921504606846976⟩, ⟨(-16859868207 : ℚ) / 288230376151711744, (33719736415 : ℚ) / 576460752303423488⟩]]

def state63 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q3.state63, box63⟩

end ABCFlow.Leg7Tangent.Q3
