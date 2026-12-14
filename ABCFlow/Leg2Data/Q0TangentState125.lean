/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0State125
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def box125 : Fin 2 → JetChecker.Box := ![![⟨(-4088337497063 : ℚ) / 1152921504606846976, (1022084374129 : ℚ) / 288230376151711744⟩, ⟨(-177211957031 : ℚ) / 288230376151711744, (708847828127 : ℚ) / 1152921504606846976⟩, ⟨(-6586261529 : ℚ) / 36028797018963968, (26345046117 : ℚ) / 144115188075855872⟩], ![⟨(-28688084620521 : ℚ) / 1152921504606846976, (3586010577607 : ℚ) / 144115188075855872⟩, ⟨(-2438135498905 : ℚ) / 576460752303423488, (4876270997829 : ℚ) / 1152921504606846976⟩, ⟨(-1426760510493 : ℚ) / 1152921504606846976, (1426760510509 : ℚ) / 1152921504606846976⟩]]

def state125 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q0.state125, box125⟩

end ABCFlow.Leg2Tangent.Q0
