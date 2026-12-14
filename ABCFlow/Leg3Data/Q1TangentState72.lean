/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1State72
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def box72 : Fin 2 → JetChecker.Box := ![![⟨(-16884409733 : ℚ) / 1152921504606846976, (8442205183 : ℚ) / 576460752303423488⟩, ⟨(-25588931137 : ℚ) / 1152921504606846976, (399827049 : ℚ) / 18014398509481984⟩, ⟨(-4941842825 : ℚ) / 288230376151711744, (4941842825 : ℚ) / 288230376151711744⟩], ![⟨(-25461042111 : ℚ) / 144115188075855872, (101844168769 : ℚ) / 576460752303423488⟩, ⟨(-231041133713 : ℚ) / 1152921504606846976, (57760283429 : ℚ) / 288230376151711744⟩, ⟨(-88641381931 : ℚ) / 576460752303423488, (177282763861 : ℚ) / 1152921504606846976⟩]]

def state72 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q1.state72, box72⟩

end ABCFlow.Leg3Tangent.Q1
