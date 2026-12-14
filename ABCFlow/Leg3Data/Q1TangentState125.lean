/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1State125
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def box125 : Fin 2 → JetChecker.Box := ![![⟨(-1833900697805 : ℚ) / 576460752303423488, (3667801396707 : ℚ) / 1152921504606846976⟩, ⟨(-652461657999 : ℚ) / 1152921504606846976, (652461658025 : ℚ) / 1152921504606846976⟩, ⟨(-97922353727 : ℚ) / 576460752303423488, (195844707463 : ℚ) / 1152921504606846976⟩], ![⟨(-27509334632257 : ℚ) / 1152921504606846976, (27509334633519 : ℚ) / 1152921504606846976⟩, ⟨(-4795987133849 : ℚ) / 1152921504606846976, (2397993566927 : ℚ) / 576460752303423488⟩, ⟨(-1416560666895 : ℚ) / 1152921504606846976, (1416560666901 : ℚ) / 1152921504606846976⟩]]

def state125 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q1.state125, box125⟩

end ABCFlow.Leg3Tangent.Q1
