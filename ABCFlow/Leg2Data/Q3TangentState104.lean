/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3State104
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def box104 : Fin 2 → JetChecker.Box := ![![⟨(-432330386265 : ℚ) / 1152921504606846976, (54041298285 : ℚ) / 144115188075855872⟩, ⟨(-206431407387 : ℚ) / 1152921504606846976, (206431407385 : ℚ) / 1152921504606846976⟩, ⟨(-92212845477 : ℚ) / 1152921504606846976, (11526605685 : ℚ) / 144115188075855872⟩], ![⟨(-28692722181 : ℚ) / 9007199254740992, (1836334218719 : ℚ) / 576460752303423488⟩, ⟨(-377712572897 : ℚ) / 288230376151711744, (1510850291603 : ℚ) / 1152921504606846976⟩, ⟨(-318369280859 : ℚ) / 576460752303423488, (318369280855 : ℚ) / 576460752303423488⟩]]

def state104 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q3.state104, box104⟩

end ABCFlow.Leg2Tangent.Q3
