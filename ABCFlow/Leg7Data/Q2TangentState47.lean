/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2State47
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def box47 : Fin 2 → JetChecker.Box := ![![⟨(-118670901 : ℚ) / 576460752303423488, (237342263 : ℚ) / 1152921504606846976⟩, ⟨(-3126463 : ℚ) / 72057594037927936, (6252929 : ℚ) / 144115188075855872⟩, ⟨(-39728405 : ℚ) / 1152921504606846976, (39728405 : ℚ) / 1152921504606846976⟩], ![⟨(-1426902993 : ℚ) / 72057594037927936, (22830448367 : ℚ) / 1152921504606846976⟩, ⟨(-120772149 : ℚ) / 72057594037927936, (1932354403 : ℚ) / 1152921504606846976⟩, ⟨(-968985175 : ℚ) / 1152921504606846976, (968985175 : ℚ) / 1152921504606846976⟩]]

def state47 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q2.state47, box47⟩

end ABCFlow.Leg7Tangent.Q2
