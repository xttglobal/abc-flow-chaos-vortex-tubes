/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0State29
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def box29 : Fin 2 → JetChecker.Box := ![![⟨(-3905733 : ℚ) / 1152921504606846976, (488215 : ℚ) / 144115188075855872⟩, ⟨(-358049 : ℚ) / 144115188075855872, (716089 : ℚ) / 288230376151711744⟩, ⟨(-167155 : ℚ) / 288230376151711744, (167155 : ℚ) / 288230376151711744⟩], ![⟨(-12400223 : ℚ) / 18014398509481984, (198403567 : ℚ) / 288230376151711744⟩, ⟨(-141349171 : ℚ) / 288230376151711744, (565396691 : ℚ) / 1152921504606846976⟩, ⟨(-107210043 : ℚ) / 1152921504606846976, (107210043 : ℚ) / 1152921504606846976⟩]]

def state29 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q0.state29, box29⟩

end ABCFlow.Leg7Tangent.Q0
