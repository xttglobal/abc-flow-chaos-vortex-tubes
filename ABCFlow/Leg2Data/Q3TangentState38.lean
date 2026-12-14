/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3State38
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def box38 : Fin 2 → JetChecker.Box := ![![⟨(-1794529 : ℚ) / 72057594037927936, (28712461 : ℚ) / 1152921504606846976⟩, ⟨(-9255045 : ℚ) / 1152921504606846976, (1156881 : ℚ) / 144115188075855872⟩, ⟨(-1081835 : ℚ) / 288230376151711744, (4327341 : ℚ) / 1152921504606846976⟩], ![⟨(-2282314799 : ℚ) / 576460752303423488, (2282314769 : ℚ) / 576460752303423488⟩, ⟨(-67539875 : ℚ) / 72057594037927936, (270159497 : ℚ) / 288230376151711744⟩, ⟨(-153289229 : ℚ) / 576460752303423488, (153289229 : ℚ) / 576460752303423488⟩]]

def state38 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q3.state38, box38⟩

end ABCFlow.Leg2Tangent.Q3
