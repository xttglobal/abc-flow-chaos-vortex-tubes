/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0State111
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def box111 : Fin 2 → JetChecker.Box := ![![⟨(-362689224309 : ℚ) / 1152921504606846976, (362689223083 : ℚ) / 1152921504606846976⟩, ⟨(-327612720781 : ℚ) / 1152921504606846976, (81903180191 : ℚ) / 288230376151711744⟩, ⟨(-142946953311 : ℚ) / 576460752303423488, (142946953323 : ℚ) / 576460752303423488⟩], ![⟨(-2871327901121 : ℚ) / 1152921504606846976, (2871327900493 : ℚ) / 1152921504606846976⟩, ⟨(-2260409298785 : ℚ) / 1152921504606846976, (141275581177 : ℚ) / 72057594037927936⟩, ⟨(-1875576251435 : ℚ) / 1152921504606846976, (1875576251393 : ℚ) / 1152921504606846976⟩]]

def state111 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q0.state111, box111⟩

end ABCFlow.Leg4Tangent.Q0
