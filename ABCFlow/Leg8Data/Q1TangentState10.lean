/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1State10
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def box10 : Fin 2 → JetChecker.Box := ![![⟨(-67135 : ℚ) / 576460752303423488, (33567 : ℚ) / 288230376151711744⟩, ⟨(-114741 : ℚ) / 1152921504606846976, (28685 : ℚ) / 288230376151711744⟩, ⟨(-85615 : ℚ) / 1152921504606846976, (42809 : ℚ) / 576460752303423488⟩], ![⟨(-14723261 : ℚ) / 576460752303423488, (3680815 : ℚ) / 144115188075855872⟩, ⟨(-12636121 : ℚ) / 576460752303423488, (25272243 : ℚ) / 1152921504606846976⟩, ⟨(-1181831 : ℚ) / 72057594037927936, (18909295 : ℚ) / 1152921504606846976⟩]]

def state10 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q1.state10, box10⟩

end ABCFlow.Leg8Tangent.Q1
