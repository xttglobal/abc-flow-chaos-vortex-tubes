/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3State12
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def box12 : Fin 2 → JetChecker.Box := ![![⟨(-109831 : ℚ) / 576460752303423488, (109829 : ℚ) / 576460752303423488⟩, ⟨(-81439 : ℚ) / 576460752303423488, (81441 : ℚ) / 576460752303423488⟩, ⟨(-27149 : ℚ) / 288230376151711744, (54297 : ℚ) / 576460752303423488⟩], ![⟨(-24187105 : ℚ) / 576460752303423488, (24187105 : ℚ) / 576460752303423488⟩, ⟨(-17996151 : ℚ) / 576460752303423488, (2249519 : ℚ) / 72057594037927936⟩, ⟨(-12033471 : ℚ) / 576460752303423488, (24066939 : ℚ) / 1152921504606846976⟩]]

def state12 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q3.state12, box12⟩

end ABCFlow.Leg8Tangent.Q3
