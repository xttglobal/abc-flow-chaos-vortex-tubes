/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State71
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box71 : Fin 2 → JetChecker.Box := ![![⟨(-637846647 : ℚ) / 288230376151711744, (1275693249 : ℚ) / 576460752303423488⟩, ⟨(-583380765 : ℚ) / 1152921504606846976, (18230649 : ℚ) / 36028797018963968⟩, ⟨(-38780703 : ℚ) / 72057594037927936, (310245619 : ℚ) / 576460752303423488⟩], ![⟨(-34814172927 : ℚ) / 576460752303423488, (69628345741 : ℚ) / 1152921504606846976⟩, ⟨(-1182099549 : ℚ) / 144115188075855872, (2364199097 : ℚ) / 288230376151711744⟩, ⟨(-10091244197 : ℚ) / 1152921504606846976, (10091244195 : ℚ) / 1152921504606846976⟩]]

def state71 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state71, box71⟩

end ABCFlow.Leg6Tangent.Q0
