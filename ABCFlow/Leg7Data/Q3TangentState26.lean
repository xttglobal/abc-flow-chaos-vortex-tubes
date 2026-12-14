/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3State26
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def box26 : Fin 2 → JetChecker.Box := ![![⟨(-2096073 : ℚ) / 1152921504606846976, (2096073 : ℚ) / 1152921504606846976⟩, ⟨(-823725 : ℚ) / 576460752303423488, (411861 : ℚ) / 288230376151711744⟩, ⟨(-84285 : ℚ) / 288230376151711744, (337141 : ℚ) / 1152921504606846976⟩], ![⟨(-451219099 : ℚ) / 1152921504606846976, (451219109 : ℚ) / 1152921504606846976⟩, ⟨(-176319211 : ℚ) / 576460752303423488, (11019951 : ℚ) / 36028797018963968⟩, ⟨(-8049437 : ℚ) / 144115188075855872, (32197749 : ℚ) / 576460752303423488⟩]]

def state26 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q3.state26, box26⟩

end ABCFlow.Leg7Tangent.Q3
