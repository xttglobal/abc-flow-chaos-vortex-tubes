/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State68
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box68 : Fin 2 → JetChecker.Box := ![![⟨(-373215579 : ℚ) / 144115188075855872, (186607775 : ℚ) / 72057594037927936⟩, ⟨(-381691437 : ℚ) / 1152921504606846976, (190845719 : ℚ) / 576460752303423488⟩, ⟨(-448511585 : ℚ) / 1152921504606846976, (14015987 : ℚ) / 36028797018963968⟩], ![⟨(-84745547583 : ℚ) / 1152921504606846976, (42372773823 : ℚ) / 576460752303423488⟩, ⟨(-6479136647 : ℚ) / 1152921504606846976, (3239568323 : ℚ) / 576460752303423488⟩, ⟨(-7626896621 : ℚ) / 1152921504606846976, (7626896621 : ℚ) / 1152921504606846976⟩]]

def state68 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state68, box68⟩

end ABCFlow.Leg6Tangent.Q3
