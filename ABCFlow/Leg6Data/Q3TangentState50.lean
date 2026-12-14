/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State50
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box50 : Fin 2 → JetChecker.Box := ![![⟨(-224873371 : ℚ) / 576460752303423488, (112436675 : ℚ) / 288230376151711744⟩, ⟨(-28219697 : ℚ) / 576460752303423488, (7054925 : ℚ) / 144115188075855872⟩, ⟨(-142621989 : ℚ) / 1152921504606846976, (17827747 : ℚ) / 144115188075855872⟩], ![⟨(-212411035 : ℚ) / 18014398509481984, (13594306251 : ℚ) / 1152921504606846976⟩, ⟨(-1714233613 : ℚ) / 1152921504606846976, (1714233615 : ℚ) / 1152921504606846976⟩, ⟨(-276312983 : ℚ) / 72057594037927936, (1105251933 : ℚ) / 288230376151711744⟩]]

def state50 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state50, box50⟩

end ABCFlow.Leg6Tangent.Q3
