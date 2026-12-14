/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State91
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box91 : Fin 2 → JetChecker.Box := ![![⟨(-451754367 : ℚ) / 72057594037927936, (1807017453 : ℚ) / 288230376151711744⟩, ⟨(-4361441889 : ℚ) / 576460752303423488, (4361441935 : ℚ) / 576460752303423488⟩, ⟨(-263426699 : ℚ) / 576460752303423488, (526853391 : ℚ) / 1152921504606846976⟩], ![⟨(-133070046075 : ℚ) / 1152921504606846976, (66535023011 : ℚ) / 576460752303423488⟩, ⟨(-139449838309 : ℚ) / 1152921504606846976, (139449838307 : ℚ) / 1152921504606846976⟩, ⟨(-529016417 : ℚ) / 72057594037927936, (8464262669 : ℚ) / 1152921504606846976⟩]]

def state91 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state91, box91⟩

end ABCFlow.Leg6Tangent.Q0
