/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0State35
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def box35 : Fin 2 → JetChecker.Box := ![![⟨(-12532575 : ℚ) / 1152921504606846976, (12532537 : ℚ) / 1152921504606846976⟩, ⟨(-5355739 : ℚ) / 1152921504606846976, (1338929 : ℚ) / 288230376151711744⟩, ⟨(-489107 : ℚ) / 288230376151711744, (1956427 : ℚ) / 1152921504606846976⟩], ![⟨(-1289593777 : ℚ) / 576460752303423488, (1289593769 : ℚ) / 576460752303423488⟩, ⟨(-922504033 : ℚ) / 1152921504606846976, (922504023 : ℚ) / 1152921504606846976⟩, ⟨(-109040627 : ℚ) / 576460752303423488, (218081255 : ℚ) / 1152921504606846976⟩]]

def state35 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q0.state35, box35⟩

end ABCFlow.Leg4Tangent.Q0
