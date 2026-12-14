/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3State18
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def box18 : Fin 2 → JetChecker.Box := ![![⟨(-526999 : ℚ) / 1152921504606846976, (526999 : ℚ) / 1152921504606846976⟩, ⟨(-405307 : ℚ) / 1152921504606846976, (202651 : ℚ) / 576460752303423488⟩, ⟨(-109023 : ℚ) / 1152921504606846976, (109023 : ℚ) / 1152921504606846976⟩], ![⟨(-119539761 : ℚ) / 1152921504606846976, (119539765 : ℚ) / 1152921504606846976⟩, ⟨(-91972939 : ℚ) / 1152921504606846976, (91972945 : ℚ) / 1152921504606846976⟩, ⟨(-24379605 : ℚ) / 1152921504606846976, (3047451 : ℚ) / 144115188075855872⟩]]

def state18 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q3.state18, box18⟩

end ABCFlow.Leg7Tangent.Q3
