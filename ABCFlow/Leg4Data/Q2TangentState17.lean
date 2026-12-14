/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2State17
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def box17 : Fin 2 → JetChecker.Box := ![![⟨(-369441 : ℚ) / 1152921504606846976, (184721 : ℚ) / 576460752303423488⟩, ⟨(-279129 : ℚ) / 1152921504606846976, (34891 : ℚ) / 144115188075855872⟩, ⟨(-85635 : ℚ) / 1152921504606846976, (42817 : ℚ) / 576460752303423488⟩], ![⟨(-1656289 : ℚ) / 18014398509481984, (26500625 : ℚ) / 288230376151711744⟩, ⟨(-40071459 : ℚ) / 576460752303423488, (40071459 : ℚ) / 576460752303423488⟩, ⟨(-24347173 : ℚ) / 1152921504606846976, (24347173 : ℚ) / 1152921504606846976⟩]]

def state17 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q2.state17, box17⟩

end ABCFlow.Leg4Tangent.Q2
