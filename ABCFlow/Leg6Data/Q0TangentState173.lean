/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State173
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box173 : Fin 2 → JetChecker.Box := ![![⟨(-856309394209 : ℚ) / 576460752303423488, (856309395467 : ℚ) / 576460752303423488⟩, ⟨(-176506092881 : ℚ) / 144115188075855872, (44126523223 : ℚ) / 36028797018963968⟩, ⟨(-420917207921 : ℚ) / 288230376151711744, (1683668831707 : ℚ) / 1152921504606846976⟩], ![⟨(-13860962898037 : ℚ) / 1152921504606846976, (6930481448799 : ℚ) / 576460752303423488⟩, ⟨(-3676331365261 : ℚ) / 576460752303423488, (7352662730515 : ℚ) / 1152921504606846976⟩, ⟨(-1033257293985 : ℚ) / 144115188075855872, (8266058351877 : ℚ) / 1152921504606846976⟩]]

def state173 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state173, box173⟩

end ABCFlow.Leg6Tangent.Q0
