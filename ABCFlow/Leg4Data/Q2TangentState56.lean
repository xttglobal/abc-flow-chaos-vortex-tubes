/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2State56
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def box56 : Fin 2 → JetChecker.Box := ![![⟨(-1527303317 : ℚ) / 1152921504606846976, (1527303391 : ℚ) / 1152921504606846976⟩, ⟨(-269575773 : ℚ) / 576460752303423488, (539151545 : ℚ) / 1152921504606846976⟩, ⟨(-444187095 : ℚ) / 1152921504606846976, (444187095 : ℚ) / 1152921504606846976⟩], ![⟨(-12121064411 : ℚ) / 144115188075855872, (96968515479 : ℚ) / 1152921504606846976⟩, ⟨(-6888021313 : ℚ) / 1152921504606846976, (6888021311 : ℚ) / 1152921504606846976⟩, ⟨(-2607410881 : ℚ) / 576460752303423488, (2607410881 : ℚ) / 576460752303423488⟩]]

def state56 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q2.state56, box56⟩

end ABCFlow.Leg4Tangent.Q2
