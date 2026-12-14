/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3State35
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def box35 : Fin 2 → JetChecker.Box := ![![⟨(-6670257 : ℚ) / 576460752303423488, (1667567 : ℚ) / 144115188075855872⟩, ⟨(-5725317 : ℚ) / 1152921504606846976, (5725327 : ℚ) / 1152921504606846976⟩, ⟨(-2041 : ℚ) / 1125899906842624, (2041 : ℚ) / 1125899906842624⟩], ![⟨(-2586993601 : ℚ) / 1152921504606846976, (161687097 : ℚ) / 72057594037927936⟩, ⟨(-58092269 : ℚ) / 72057594037927936, (464738137 : ℚ) / 576460752303423488⟩, ⟨(-219938951 : ℚ) / 1152921504606846976, (27492369 : ℚ) / 144115188075855872⟩]]

def state35 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q3.state35, box35⟩

end ABCFlow.Leg3Tangent.Q3
