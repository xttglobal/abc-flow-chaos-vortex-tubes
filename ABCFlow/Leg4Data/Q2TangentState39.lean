/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2State39
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def box39 : Fin 2 → JetChecker.Box := ![![⟨(-15632525 : ℚ) / 576460752303423488, (977033 : ℚ) / 36028797018963968⟩, ⟨(-9186173 : ℚ) / 1152921504606846976, (4593083 : ℚ) / 576460752303423488⟩, ⟨(-4639177 : ℚ) / 1152921504606846976, (579897 : ℚ) / 144115188075855872⟩], ![⟨(-5433296625 : ℚ) / 1152921504606846976, (2716648319 : ℚ) / 576460752303423488⟩, ⟨(-1110119555 : ℚ) / 1152921504606846976, (1110119549 : ℚ) / 1152921504606846976⟩, ⟨(-333324883 : ℚ) / 1152921504606846976, (166662441 : ℚ) / 576460752303423488⟩]]

def state39 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q2.state39, box39⟩

end ABCFlow.Leg4Tangent.Q2
