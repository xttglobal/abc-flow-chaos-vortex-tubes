/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3State4
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def box4 : Fin 2 → JetChecker.Box := ![![⟨(-14267 : ℚ) / 576460752303423488, (28535 : ℚ) / 1152921504606846976⟩, ⟨(-11871 : ℚ) / 576460752303423488, (23743 : ℚ) / 1152921504606846976⟩, ⟨(-1429 : ℚ) / 72057594037927936, (1429 : ℚ) / 72057594037927936⟩], ![⟨(-927409 : ℚ) / 144115188075855872, (7419271 : ℚ) / 1152921504606846976⟩, ⟨(-6202113 : ℚ) / 1152921504606846976, (24227 : ℚ) / 4503599627370496⟩, ⟨(-5976405 : ℚ) / 1152921504606846976, (5976405 : ℚ) / 1152921504606846976⟩]]

def state4 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q3.state4, box4⟩

end ABCFlow.Leg3Tangent.Q3
