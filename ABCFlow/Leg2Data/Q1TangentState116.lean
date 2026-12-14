/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1State116
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def box116 : Fin 2 → JetChecker.Box := ![![⟨(-844561743351 : ℚ) / 1152921504606846976, (844561742841 : ℚ) / 1152921504606846976⟩, ⟨(-633719013667 : ℚ) / 1152921504606846976, (158429753419 : ℚ) / 288230376151711744⟩, ⟨(-305726636387 : ℚ) / 1152921504606846976, (305726636401 : ℚ) / 1152921504606846976⟩], ![⟨(-1520841718287 : ℚ) / 288230376151711744, (3041683436405 : ℚ) / 576460752303423488⟩, ⟨(-4388461002345 : ℚ) / 1152921504606846976, (4388461002337 : ℚ) / 1152921504606846976⟩, ⟨(-2077848856251 : ℚ) / 1152921504606846976, (1038924428127 : ℚ) / 576460752303423488⟩]]

def state116 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q1.state116, box116⟩

end ABCFlow.Leg2Tangent.Q1
