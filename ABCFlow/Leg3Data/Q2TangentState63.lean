/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2State63
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def box63 : Fin 2 → JetChecker.Box := ![![⟨(-7697325613 : ℚ) / 1152921504606846976, (7697323391 : ℚ) / 1152921504606846976⟩, ⟨(-2702166599 : ℚ) / 576460752303423488, (5404333191 : ℚ) / 1152921504606846976⟩, ⟨(-5722834609 : ℚ) / 1152921504606846976, (2861417305 : ℚ) / 576460752303423488⟩], ![⟨(-99847766335 : ℚ) / 576460752303423488, (199695532941 : ℚ) / 1152921504606846976⟩, ⟨(-13258903635 : ℚ) / 288230376151711744, (6629451817 : ℚ) / 144115188075855872⟩, ⟨(-27794350873 : ℚ) / 576460752303423488, (55588701747 : ℚ) / 1152921504606846976⟩]]

def state63 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q2.state63, box63⟩

end ABCFlow.Leg3Tangent.Q2
