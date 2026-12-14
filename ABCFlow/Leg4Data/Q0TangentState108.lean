/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0State108
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def box108 : Fin 2 → JetChecker.Box := ![![⟨(-427775088235 : ℚ) / 1152921504606846976, (213887543255 : ℚ) / 576460752303423488⟩, ⟨(-277493598981 : ℚ) / 1152921504606846976, (138746799481 : ℚ) / 576460752303423488⟩, ⟨(-161070476255 : ℚ) / 1152921504606846976, (40267619067 : ℚ) / 288230376151711744⟩], ![⟨(-3488005058299 : ℚ) / 1152921504606846976, (436000632177 : ℚ) / 144115188075855872⟩, ⟨(-484052973999 : ℚ) / 288230376151711744, (968105948025 : ℚ) / 576460752303423488⟩, ⟨(-1060435908549 : ℚ) / 1152921504606846976, (1060435908523 : ℚ) / 1152921504606846976⟩]]

def state108 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q0.state108, box108⟩

end ABCFlow.Leg4Tangent.Q0
