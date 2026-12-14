/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2State48
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def box48 : Fin 2 → JetChecker.Box := ![![⟨(-29629121 : ℚ) / 144115188075855872, (237032547 : ℚ) / 1152921504606846976⟩, ⟨(-49129965 : ℚ) / 1152921504606846976, (49129951 : ℚ) / 1152921504606846976⟩, ⟨(-41068435 : ℚ) / 1152921504606846976, (41068433 : ℚ) / 1152921504606846976⟩], ![⟨(-25400221475 : ℚ) / 1152921504606846976, (25400221527 : ℚ) / 1152921504606846976⟩, ⟨(-1684567633 : ℚ) / 1152921504606846976, (842283813 : ℚ) / 576460752303423488⟩, ⟨(-918713869 : ℚ) / 1152921504606846976, (918713871 : ℚ) / 1152921504606846976⟩]]

def state48 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q2.state48, box48⟩

end ABCFlow.Leg3Tangent.Q2
