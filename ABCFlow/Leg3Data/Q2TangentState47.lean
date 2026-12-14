/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2State47
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def box47 : Fin 2 → JetChecker.Box := ![![⟨(-189903353 : ℚ) / 1152921504606846976, (189902993 : ℚ) / 1152921504606846976⟩, ⟨(-38749415 : ℚ) / 1152921504606846976, (4843675 : ℚ) / 144115188075855872⟩, ⟨(-1970323 : ℚ) / 72057594037927936, (31525165 : ℚ) / 1152921504606846976⟩], ![⟨(-21453624403 : ℚ) / 1152921504606846976, (21453624447 : ℚ) / 1152921504606846976⟩, ⟨(-776749033 : ℚ) / 576460752303423488, (388374515 : ℚ) / 288230376151711744⟩, ⟨(-198768413 : ℚ) / 288230376151711744, (795073653 : ℚ) / 1152921504606846976⟩]]

def state47 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q2.state47, box47⟩

end ABCFlow.Leg3Tangent.Q2
