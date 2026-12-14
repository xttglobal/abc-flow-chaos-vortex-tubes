/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3State103
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def box103 : Fin 2 → JetChecker.Box := ![![⟨(-27722105977 : ℚ) / 72057594037927936, (443553696763 : ℚ) / 1152921504606846976⟩, ⟨(-165469629389 : ℚ) / 1152921504606846976, (165469629407 : ℚ) / 1152921504606846976⟩, ⟨(-69890251585 : ℚ) / 1152921504606846976, (8736281447 : ℚ) / 144115188075855872⟩], ![⟨(-505817352779 : ℚ) / 144115188075855872, (2023269409661 : ℚ) / 576460752303423488⟩, ⟨(-325571516013 : ℚ) / 288230376151711744, (325571516019 : ℚ) / 288230376151711744⟩, ⟨(-259405185145 : ℚ) / 576460752303423488, (518810370277 : ℚ) / 1152921504606846976⟩]]

def state103 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q3.state103, box103⟩

end ABCFlow.Leg3Tangent.Q3
