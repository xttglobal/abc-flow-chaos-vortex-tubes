/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3State85
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def box85 : Fin 2 → JetChecker.Box := ![![⟨(-243997449075 : ℚ) / 1152921504606846976, (243997449373 : ℚ) / 1152921504606846976⟩, ⟨(-84959251801 : ℚ) / 1152921504606846976, (42479625905 : ℚ) / 576460752303423488⟩, ⟨(-17266664979 : ℚ) / 288230376151711744, (34533329955 : ℚ) / 576460752303423488⟩], ![⟨(-1849110381897 : ℚ) / 1152921504606846976, (924555191189 : ℚ) / 576460752303423488⟩, ⟨(-615519502663 : ℚ) / 1152921504606846976, (615519502659 : ℚ) / 1152921504606846976⟩, ⟨(-499879434503 : ℚ) / 1152921504606846976, (31242464657 : ℚ) / 72057594037927936⟩]]

def state85 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q3.state85, box85⟩

end ABCFlow.Leg8Tangent.Q3
