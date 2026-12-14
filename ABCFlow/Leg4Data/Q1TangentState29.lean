/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1State29
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def box29 : Fin 2 → JetChecker.Box := ![![⟨(-1546947 : ℚ) / 576460752303423488, (1546957 : ℚ) / 576460752303423488⟩, ⟨(-274325 : ℚ) / 144115188075855872, (1097313 : ℚ) / 576460752303423488⟩, ⟨(-255005 : ℚ) / 576460752303423488, (127503 : ℚ) / 288230376151711744⟩], ![⟨(-195349291 : ℚ) / 288230376151711744, (48837321 : ℚ) / 72057594037927936⟩, ⟨(-266737767 : ℚ) / 576460752303423488, (533475505 : ℚ) / 1152921504606846976⟩, ⟨(-48479691 : ℚ) / 576460752303423488, (48479691 : ℚ) / 576460752303423488⟩]]

def state29 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q1.state29, box29⟩

end ABCFlow.Leg4Tangent.Q1
