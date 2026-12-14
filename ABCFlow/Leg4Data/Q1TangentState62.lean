/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1State62
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def box62 : Fin 2 → JetChecker.Box := ![![⟨(-6597119597 : ℚ) / 1152921504606846976, (824640353 : ℚ) / 144115188075855872⟩, ⟨(-3469631875 : ℚ) / 1152921504606846976, (3469631883 : ℚ) / 1152921504606846976⟩, ⟨(-4047230027 : ℚ) / 1152921504606846976, (1011807507 : ℚ) / 288230376151711744⟩], ![⟨(-105505449581 : ℚ) / 576460752303423488, (52752723759 : ℚ) / 288230376151711744⟩, ⟨(-16876762205 : ℚ) / 576460752303423488, (33753524403 : ℚ) / 1152921504606846976⟩, ⟨(-38732840163 : ℚ) / 1152921504606846976, (38732840163 : ℚ) / 1152921504606846976⟩]]

def state62 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q1.state62, box62⟩

end ABCFlow.Leg4Tangent.Q1
