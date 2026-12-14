/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State78
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box78 : Fin 2 → JetChecker.Box := ![![⟨(-2955911675 : ℚ) / 1152921504606846976, (738977905 : ℚ) / 288230376151711744⟩, ⟨(-170109659 : ℚ) / 144115188075855872, (680438641 : ℚ) / 576460752303423488⟩, ⟨(-1153659133 : ℚ) / 1152921504606846976, (288414779 : ℚ) / 288230376151711744⟩], ![⟨(-7941815949 : ℚ) / 144115188075855872, (31767263767 : ℚ) / 576460752303423488⟩, ⟨(-21690495749 : ℚ) / 1152921504606846976, (21690495743 : ℚ) / 1152921504606846976⟩, ⟨(-9202949559 : ℚ) / 576460752303423488, (9202949559 : ℚ) / 576460752303423488⟩]]

def state78 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state78, box78⟩

end ABCFlow.Leg6Tangent.Q0
