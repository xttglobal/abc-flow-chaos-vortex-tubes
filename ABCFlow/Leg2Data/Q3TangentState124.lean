/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3State124
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def box124 : Fin 2 → JetChecker.Box := ![![⟨(-227255377549 : ℚ) / 72057594037927936, (3636086040703 : ℚ) / 1152921504606846976⟩, ⟨(-763239633443 : ℚ) / 1152921504606846976, (763239633463 : ℚ) / 1152921504606846976⟩, ⟨(-238889344273 : ℚ) / 1152921504606846976, (59722336071 : ℚ) / 288230376151711744⟩], ![⟨(-25642221783157 : ℚ) / 1152921504606846976, (25642221782111 : ℚ) / 1152921504606846976⟩, ⟨(-1319600693213 : ℚ) / 288230376151711744, (659800346603 : ℚ) / 144115188075855872⟩, ⟨(-813092336253 : ℚ) / 576460752303423488, (1626184672487 : ℚ) / 1152921504606846976⟩]]

def state124 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q3.state124, box124⟩

end ABCFlow.Leg2Tangent.Q3
