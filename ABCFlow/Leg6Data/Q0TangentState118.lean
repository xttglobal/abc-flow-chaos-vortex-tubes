/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State118
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box118 : Fin 2 → JetChecker.Box := ![![⟨(-563805989139 : ℚ) / 1152921504606846976, (140951498377 : ℚ) / 288230376151711744⟩, ⟨(-12378247667 : ℚ) / 576460752303423488, (6189123881 : ℚ) / 288230376151711744⟩, ⟨(-2671930409 : ℚ) / 576460752303423488, (5343860817 : ℚ) / 1152921504606846976⟩], ![⟨(-9091116445515 : ℚ) / 1152921504606846976, (9091116444847 : ℚ) / 1152921504606846976⟩, ⟨(-337988703237 : ℚ) / 1152921504606846976, (84497175809 : ℚ) / 288230376151711744⟩, ⟨(-18412236981 : ℚ) / 576460752303423488, (9206118491 : ℚ) / 288230376151711744⟩]]

def state118 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state118, box118⟩

end ABCFlow.Leg6Tangent.Q0
