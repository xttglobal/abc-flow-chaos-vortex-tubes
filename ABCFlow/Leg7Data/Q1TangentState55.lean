/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1State55
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def box55 : Fin 2 → JetChecker.Box := ![![⟨(-399758575 : ℚ) / 288230376151711744, (799515903 : ℚ) / 576460752303423488⟩, ⟨(-259360529 : ℚ) / 576460752303423488, (32420065 : ℚ) / 72057594037927936⟩, ⟨(-27410827 : ℚ) / 72057594037927936, (219286615 : ℚ) / 576460752303423488⟩], ![⟨(-88962524339 : ℚ) / 1152921504606846976, (88962524595 : ℚ) / 1152921504606846976⟩, ⟨(-6650499555 : ℚ) / 1152921504606846976, (6650499557 : ℚ) / 1152921504606846976⟩, ⟨(-4976622979 : ℚ) / 1152921504606846976, (2488311489 : ℚ) / 576460752303423488⟩]]

def state55 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q1.state55, box55⟩

end ABCFlow.Leg7Tangent.Q1
