/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0State4
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def box4 : Fin 2 → JetChecker.Box := ![![⟨(-28537 : ℚ) / 1152921504606846976, (28539 : ℚ) / 1152921504606846976⟩, ⟨(-11871 : ℚ) / 576460752303423488, (23741 : ℚ) / 1152921504606846976⟩, ⟨(-1429 : ℚ) / 72057594037927936, (22865 : ℚ) / 1152921504606846976⟩], ![⟨(-7420771 : ℚ) / 1152921504606846976, (7420769 : ℚ) / 1152921504606846976⟩, ⟨(-3101093 : ℚ) / 576460752303423488, (6202185 : ℚ) / 1152921504606846976⟩, ⟨(-2988205 : ℚ) / 576460752303423488, (5976413 : ℚ) / 1152921504606846976⟩]]

def state4 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q0.state4, box4⟩

end ABCFlow.Leg3Tangent.Q0
