/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2State82
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def box82 : Fin 2 → JetChecker.Box := ![![⟨(-14961918023 : ℚ) / 144115188075855872, (119695345045 : ℚ) / 1152921504606846976⟩, ⟨(-50290359607 : ℚ) / 1152921504606846976, (25145179799 : ℚ) / 576460752303423488⟩, ⟨(-59570143613 : ℚ) / 1152921504606846976, (29785071813 : ℚ) / 576460752303423488⟩], ![⟨(-66289095891 : ℚ) / 72057594037927936, (1060625534213 : ℚ) / 1152921504606846976⟩, ⟨(-105670160935 : ℚ) / 288230376151711744, (105670160937 : ℚ) / 288230376151711744⟩, ⟨(-499910828553 : ℚ) / 1152921504606846976, (249955414271 : ℚ) / 576460752303423488⟩]]

def state82 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q2.state82, box82⟩

end ABCFlow.Leg2Tangent.Q2
