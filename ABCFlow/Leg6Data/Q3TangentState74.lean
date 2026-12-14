/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State74
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box74 : Fin 2 → JetChecker.Box := ![![⟨(-2311124583 : ℚ) / 1152921504606846976, (2311124447 : ℚ) / 1152921504606846976⟩, ⟨(-789073867 : ℚ) / 1152921504606846976, (789073871 : ℚ) / 1152921504606846976⟩, ⟨(-796041679 : ℚ) / 1152921504606846976, (398020839 : ℚ) / 576460752303423488⟩], ![⟨(-58530019035 : ℚ) / 1152921504606846976, (58530019075 : ℚ) / 1152921504606846976⟩, ⟨(-3153789711 : ℚ) / 288230376151711744, (12615158843 : ℚ) / 1152921504606846976⟩, ⟨(-3188742347 : ℚ) / 288230376151711744, (3188742347 : ℚ) / 288230376151711744⟩]]

def state74 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state74, box74⟩

end ABCFlow.Leg6Tangent.Q3
