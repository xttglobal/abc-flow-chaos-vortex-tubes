/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State80
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box80 : Fin 2 → JetChecker.Box := ![![⟨(-3627044257 : ℚ) / 1152921504606846976, (906761051 : ℚ) / 288230376151711744⟩, ⟨(-480350111 : ℚ) / 288230376151711744, (960700231 : ℚ) / 576460752303423488⟩, ⟨(-1389172765 : ℚ) / 1152921504606846976, (694586373 : ℚ) / 576460752303423488⟩], ![⟨(-18278542877 : ℚ) / 288230376151711744, (36557085729 : ℚ) / 576460752303423488⟩, ⟨(-30636528089 : ℚ) / 1152921504606846976, (30636528083 : ℚ) / 1152921504606846976⟩, ⟨(-22168064695 : ℚ) / 1152921504606846976, (22168064695 : ℚ) / 1152921504606846976⟩]]

def state80 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state80, box80⟩

end ABCFlow.Leg6Tangent.Q0
