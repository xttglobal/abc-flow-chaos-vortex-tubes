/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0State60
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def box60 : Fin 2 → JetChecker.Box := ![![⟨(-5862986113 : ℚ) / 1152921504606846976, (5862985467 : ℚ) / 1152921504606846976⟩, ⟨(-383035355 : ℚ) / 144115188075855872, (3064282839 : ℚ) / 1152921504606846976⟩, ⟨(-3179768737 : ℚ) / 1152921504606846976, (3179768735 : ℚ) / 1152921504606846976⟩], ![⟨(-168444740655 : ℚ) / 1152921504606846976, (42111186087 : ℚ) / 288230376151711744⟩, ⟨(-6735336761 : ℚ) / 288230376151711744, (13470673525 : ℚ) / 576460752303423488⟩, ⟨(-27447971059 : ℚ) / 1152921504606846976, (6861992765 : ℚ) / 288230376151711744⟩]]

def state60 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q0.state60, box60⟩

end ABCFlow.Leg8Tangent.Q0
