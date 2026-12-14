/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2State68
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def box68 : Fin 2 → JetChecker.Box := ![![⟨(-9384177411 : ℚ) / 576460752303423488, (18768357331 : ℚ) / 1152921504606846976⟩, ⟨(-21335143043 : ℚ) / 1152921504606846976, (21335143053 : ℚ) / 1152921504606846976⟩, ⟨(-19190443761 : ℚ) / 1152921504606846976, (19190443763 : ℚ) / 1152921504606846976⟩], ![⟨(-265721524613 : ℚ) / 1152921504606846976, (265721527213 : ℚ) / 1152921504606846976⟩, ⟨(-167028952901 : ℚ) / 1152921504606846976, (167028952911 : ℚ) / 1152921504606846976⟩, ⟨(-149420228027 : ℚ) / 1152921504606846976, (149420228031 : ℚ) / 1152921504606846976⟩]]

def state68 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q2.state68, box68⟩

end ABCFlow.Leg7Tangent.Q2
