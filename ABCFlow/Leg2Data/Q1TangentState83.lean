/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1State83
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def box83 : Fin 2 → JetChecker.Box := ![![⟨(-17467686907 : ℚ) / 144115188075855872, (139741494639 : ℚ) / 1152921504606846976⟩, ⟨(-56257170173 : ℚ) / 1152921504606846976, (56257170163 : ℚ) / 1152921504606846976⟩, ⟨(-58090190949 : ℚ) / 1152921504606846976, (58090190957 : ℚ) / 1152921504606846976⟩], ![⟨(-617250429569 : ℚ) / 576460752303423488, (617250429351 : ℚ) / 576460752303423488⟩, ⟨(-235985268851 : ℚ) / 576460752303423488, (471970537691 : ℚ) / 1152921504606846976⟩, ⟨(-486735594479 : ℚ) / 1152921504606846976, (243367797243 : ℚ) / 576460752303423488⟩]]

def state83 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q1.state83, box83⟩

end ABCFlow.Leg2Tangent.Q1
