/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1State65
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def box65 : Fin 2 → JetChecker.Box := ![![⟨(-10677860981 : ℚ) / 1152921504606846976, (10677864107 : ℚ) / 1152921504606846976⟩, ⟨(-8847257305 : ℚ) / 1152921504606846976, (4423628657 : ℚ) / 576460752303423488⟩, ⟨(-8415900911 : ℚ) / 1152921504606846976, (8415900911 : ℚ) / 1152921504606846976⟩], ![⟨(-59761886739 : ℚ) / 288230376151711744, (14940471435 : ℚ) / 72057594037927936⟩, ⟨(-77614586281 : ℚ) / 1152921504606846976, (77614586273 : ℚ) / 1152921504606846976⟩, ⟨(-4589362125 : ℚ) / 72057594037927936, (73429793999 : ℚ) / 1152921504606846976⟩]]

def state65 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q1.state65, box65⟩

end ABCFlow.Leg4Tangent.Q1
