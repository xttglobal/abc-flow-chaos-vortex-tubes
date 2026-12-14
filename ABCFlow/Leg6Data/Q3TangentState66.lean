/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State66
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box66 : Fin 2 → JetChecker.Box := ![![⟨(-1538592371 : ℚ) / 576460752303423488, (3077184493 : ℚ) / 1152921504606846976⟩, ⟨(-144177435 : ℚ) / 576460752303423488, (288354871 : ℚ) / 1152921504606846976⟩, ⟨(-148379923 : ℚ) / 576460752303423488, (74189961 : ℚ) / 288230376151711744⟩], ![⟨(-89104505931 : ℚ) / 1152921504606846976, (89104505999 : ℚ) / 1152921504606846976⟩, ⟨(-5204828067 : ℚ) / 1152921504606846976, (5204828067 : ℚ) / 1152921504606846976⟩, ⟨(-674857633 : ℚ) / 144115188075855872, (5398861063 : ℚ) / 1152921504606846976⟩]]

def state66 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state66, box66⟩

end ABCFlow.Leg6Tangent.Q3
