/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3State104
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def box104 : Fin 2 → JetChecker.Box := ![![⟨(-631006275177 : ℚ) / 1152921504606846976, (157751567589 : ℚ) / 288230376151711744⟩, ⟨(-197468759401 : ℚ) / 1152921504606846976, (197468759409 : ℚ) / 1152921504606846976⟩, ⟨(-82903550809 : ℚ) / 1152921504606846976, (82903550809 : ℚ) / 1152921504606846976⟩], ![⟨(-2634891911765 : ℚ) / 576460752303423488, (5269783826623 : ℚ) / 1152921504606846976⟩, ⟨(-709304530881 : ℚ) / 576460752303423488, (1418609061769 : ℚ) / 1152921504606846976⟩, ⟨(-561753895433 : ℚ) / 1152921504606846976, (70219236929 : ℚ) / 144115188075855872⟩]]

def state104 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q3.state104, box104⟩

end ABCFlow.Leg4Tangent.Q3
