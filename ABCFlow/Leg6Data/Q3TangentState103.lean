/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State103
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box103 : Fin 2 → JetChecker.Box := ![![⟨(-6392851125 : ℚ) / 144115188075855872, (51142808797 : ℚ) / 1152921504606846976⟩, ⟨(-2238443713 : ℚ) / 72057594037927936, (17907549697 : ℚ) / 576460752303423488⟩, ⟨(-128202761 : ℚ) / 576460752303423488, (16025345 : ℚ) / 72057594037927936⟩], ![⟨(-842931158779 : ℚ) / 1152921504606846976, (842931158759 : ℚ) / 1152921504606846976⟩, ⟨(-571798553407 : ℚ) / 1152921504606846976, (571798553357 : ℚ) / 1152921504606846976⟩, ⟨(-1834006933 : ℚ) / 576460752303423488, (458501733 : ℚ) / 144115188075855872⟩]]

def state103 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state103, box103⟩

end ABCFlow.Leg6Tangent.Q3
