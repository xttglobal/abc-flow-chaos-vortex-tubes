/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3State103
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def box103 : Fin 2 → JetChecker.Box := ![![⟨(-85708246875 : ℚ) / 144115188075855872, (342832984847 : ℚ) / 576460752303423488⟩, ⟨(-166529449275 : ℚ) / 1152921504606846976, (83264724641 : ℚ) / 576460752303423488⟩, ⟨(-38616661917 : ℚ) / 576460752303423488, (77233323833 : ℚ) / 1152921504606846976⟩], ![⟨(-2873898449683 : ℚ) / 576460752303423488, (5747796902771 : ℚ) / 1152921504606846976⟩, ⟨(-604658690739 : ℚ) / 576460752303423488, (302329345371 : ℚ) / 288230376151711744⟩, ⟨(-530407458111 : ℚ) / 1152921504606846976, (530407458109 : ℚ) / 1152921504606846976⟩]]

def state103 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q3.state103, box103⟩

end ABCFlow.Leg4Tangent.Q3
