/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3State46
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def box46 : Fin 2 → JetChecker.Box := ![![⟨(-190384201 : ℚ) / 1152921504606846976, (190384123 : ℚ) / 1152921504606846976⟩, ⟨(-20254923 : ℚ) / 576460752303423488, (2531865 : ℚ) / 72057594037927936⟩, ⟨(-30988137 : ℚ) / 1152921504606846976, (30988139 : ℚ) / 1152921504606846976⟩], ![⟨(-9633155349 : ℚ) / 576460752303423488, (2408288871 : ℚ) / 144115188075855872⟩, ⟨(-1811780543 : ℚ) / 1152921504606846976, (1811780553 : ℚ) / 1152921504606846976⟩, ⟨(-856107639 : ℚ) / 1152921504606846976, (856107639 : ℚ) / 1152921504606846976⟩]]

def state46 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q3.state46, box46⟩

end ABCFlow.Leg7Tangent.Q3
