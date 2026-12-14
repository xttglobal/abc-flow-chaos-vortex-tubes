/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1State51
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def box51 : Fin 2 → JetChecker.Box := ![![⟨(-54690919 : ℚ) / 144115188075855872, (437528187 : ℚ) / 1152921504606846976⟩, ⟨(-99277093 : ℚ) / 1152921504606846976, (24819277 : ℚ) / 288230376151711744⟩, ⟨(-44357249 : ℚ) / 576460752303423488, (44357249 : ℚ) / 576460752303423488⟩], ![⟨(-20987725551 : ℚ) / 576460752303423488, (41975450033 : ℚ) / 1152921504606846976⟩, ⟨(-279980131 : ℚ) / 144115188075855872, (2239841035 : ℚ) / 1152921504606846976⟩, ⟨(-1475380071 : ℚ) / 1152921504606846976, (1475380071 : ℚ) / 1152921504606846976⟩]]

def state51 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q1.state51, box51⟩

end ABCFlow.Leg4Tangent.Q1
