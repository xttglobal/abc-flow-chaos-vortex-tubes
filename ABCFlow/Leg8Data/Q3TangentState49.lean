/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3State49
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def box49 : Fin 2 → JetChecker.Box := ![![⟨(-93919697 : ℚ) / 288230376151711744, (375678893 : ℚ) / 1152921504606846976⟩, ⟨(-41339415 : ℚ) / 576460752303423488, (82678839 : ℚ) / 1152921504606846976⟩, ⟨(-70816615 : ℚ) / 1152921504606846976, (70816613 : ℚ) / 1152921504606846976⟩], ![⟨(-15270889145 : ℚ) / 576460752303423488, (3817722307 : ℚ) / 144115188075855872⟩, ⟨(-1974845259 : ℚ) / 1152921504606846976, (1974845265 : ℚ) / 1152921504606846976⟩, ⟨(-582947475 : ℚ) / 576460752303423488, (1165894949 : ℚ) / 1152921504606846976⟩]]

def state49 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q3.state49, box49⟩

end ABCFlow.Leg8Tangent.Q3
