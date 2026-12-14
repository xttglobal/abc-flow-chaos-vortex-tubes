/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1State5
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def box5 : Fin 2 → JetChecker.Box := ![![⟨(-36571 : ℚ) / 1152921504606846976, (36573 : ℚ) / 1152921504606846976⟩, ⟨(-28457 : ℚ) / 1152921504606846976, (3557 : ℚ) / 144115188075855872⟩, ⟨(-1873 : ℚ) / 72057594037927936, (1873 : ℚ) / 72057594037927936⟩], ![⟨(-9596593 : ℚ) / 1152921504606846976, (4798297 : ℚ) / 576460752303423488⟩, ⟨(-7506563 : ℚ) / 1152921504606846976, (1876641 : ℚ) / 288230376151711744⟩, ⟨(-7913171 : ℚ) / 1152921504606846976, (7913173 : ℚ) / 1152921504606846976⟩]]

def state5 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q1.state5, box5⟩

end ABCFlow.Leg3Tangent.Q1
