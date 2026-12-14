/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1State69
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def box69 : Fin 2 → JetChecker.Box := ![![⟨(-4170564493 : ℚ) / 288230376151711744, (16682258083 : ℚ) / 1152921504606846976⟩, ⟨(-12102934387 : ℚ) / 576460752303423488, (24205868775 : ℚ) / 1152921504606846976⟩, ⟨(-2594745257 : ℚ) / 144115188075855872, (2594745257 : ℚ) / 144115188075855872⟩], ![⟨(-197356521869 : ℚ) / 1152921504606846976, (98678261311 : ℚ) / 576460752303423488⟩, ⟨(-177492830987 : ℚ) / 1152921504606846976, (88746415495 : ℚ) / 576460752303423488⟩, ⟨(-75624491705 : ℚ) / 576460752303423488, (151248983415 : ℚ) / 1152921504606846976⟩]]

def state69 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q1.state69, box69⟩

end ABCFlow.Leg8Tangent.Q1
