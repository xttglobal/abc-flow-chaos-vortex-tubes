/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State67
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box67 : Fin 2 → JetChecker.Box := ![![⟨(-3064309157 : ℚ) / 1152921504606846976, (3064308913 : ℚ) / 1152921504606846976⟩, ⟨(-335821409 : ℚ) / 1152921504606846976, (167910705 : ℚ) / 576460752303423488⟩, ⟨(-93331511 : ℚ) / 288230376151711744, (186663021 : ℚ) / 576460752303423488⟩], ![⟨(-43947864871 : ℚ) / 576460752303423488, (87895729807 : ℚ) / 1152921504606846976⟩, ⟨(-1464491859 : ℚ) / 288230376151711744, (1464491859 : ℚ) / 288230376151711744⟩, ⟨(-6534587571 : ℚ) / 1152921504606846976, (3267293785 : ℚ) / 576460752303423488⟩]]

def state67 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state67, box67⟩

end ABCFlow.Leg6Tangent.Q3
