/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State186
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box186 : Fin 2 → JetChecker.Box := ![![⟨(-17495291404171 : ℚ) / 1152921504606846976, (17495291408197 : ℚ) / 1152921504606846976⟩, ⟨(-2705092261895 : ℚ) / 1152921504606846976, (2705092261909 : ℚ) / 1152921504606846976⟩, ⟨(-1782090484077 : ℚ) / 1152921504606846976, (1782090484107 : ℚ) / 1152921504606846976⟩], ![⟨(-95443702299463 : ℚ) / 1152921504606846976, (23860925574691 : ℚ) / 288230376151711744⟩, ⟨(-6726604095227 : ℚ) / 576460752303423488, (13453208190453 : ℚ) / 1152921504606846976⟩, ⟨(-8723438509903 : ℚ) / 1152921504606846976, (2180859627475 : ℚ) / 288230376151711744⟩]]

def state186 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state186, box186⟩

end ABCFlow.Leg6Tangent.Q0
