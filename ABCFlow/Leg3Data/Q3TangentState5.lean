/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3State5
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def box5 : Fin 2 → JetChecker.Box := ![![⟨(-36569 : ℚ) / 1152921504606846976, (18285 : ℚ) / 576460752303423488⟩, ⟨(-28455 : ℚ) / 1152921504606846976, (3557 : ℚ) / 144115188075855872⟩, ⟨(-29969 : ℚ) / 1152921504606846976, (29969 : ℚ) / 1152921504606846976⟩], ![⟨(-9594851 : ℚ) / 1152921504606846976, (4797425 : ℚ) / 576460752303423488⟩, ⟨(-938309 : ℚ) / 144115188075855872, (7506471 : ℚ) / 1152921504606846976⟩, ⟨(-7912869 : ℚ) / 1152921504606846976, (7912869 : ℚ) / 1152921504606846976⟩]]

def state5 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q3.state5, box5⟩

end ABCFlow.Leg3Tangent.Q3
