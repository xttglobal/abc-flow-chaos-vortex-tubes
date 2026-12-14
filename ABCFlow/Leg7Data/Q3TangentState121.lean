/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3State121
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def box121 : Fin 2 → JetChecker.Box := ![![⟨(-3289460210851 : ℚ) / 1152921504606846976, (822365052627 : ℚ) / 288230376151711744⟩, ⟨(-1466273274089 : ℚ) / 1152921504606846976, (733136637053 : ℚ) / 576460752303423488⟩, ⟨(-566598584863 : ℚ) / 1152921504606846976, (566598584869 : ℚ) / 1152921504606846976⟩], ![⟨(-10569832234459 : ℚ) / 576460752303423488, (21139664469885 : ℚ) / 1152921504606846976⟩, ⟨(-9233467360375 : ℚ) / 1152921504606846976, (9233467360447 : ℚ) / 1152921504606846976⟩, ⟨(-1756438659743 : ℚ) / 576460752303423488, (3512877319537 : ℚ) / 1152921504606846976⟩]]

def state121 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q3.state121, box121⟩

end ABCFlow.Leg7Tangent.Q3
