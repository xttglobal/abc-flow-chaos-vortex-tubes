/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2State59
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def box59 : Fin 2 → JetChecker.Box := ![![⟨(-476098969 : ℚ) / 144115188075855872, (3808793539 : ℚ) / 1152921504606846976⟩, ⟨(-929323661 : ℚ) / 576460752303423488, (1858647323 : ℚ) / 1152921504606846976⟩, ⟨(-1750001629 : ℚ) / 1152921504606846976, (875000815 : ℚ) / 576460752303423488⟩], ![⟨(-73137405045 : ℚ) / 576460752303423488, (146274810007 : ℚ) / 1152921504606846976⟩, ⟨(-2455317357 : ℚ) / 144115188075855872, (19642538857 : ℚ) / 1152921504606846976⟩, ⟨(-9032418525 : ℚ) / 576460752303423488, (2258104631 : ℚ) / 144115188075855872⟩]]

def state59 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q2.state59, box59⟩

end ABCFlow.Leg2Tangent.Q2
