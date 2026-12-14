/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3State21
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def box21 : Fin 2 → JetChecker.Box := ![![⟨(-51231 : ℚ) / 72057594037927936, (819685 : ℚ) / 1152921504606846976⟩, ⟨(-665389 : ℚ) / 1152921504606846976, (166349 : ℚ) / 288230376151711744⟩, ⟨(-68421 : ℚ) / 576460752303423488, (68421 : ℚ) / 576460752303423488⟩], ![⟨(-94112429 : ℚ) / 576460752303423488, (94112427 : ℚ) / 576460752303423488⟩, ⟨(-76483861 : ℚ) / 576460752303423488, (152967715 : ℚ) / 1152921504606846976⟩, ⟨(-14890399 : ℚ) / 576460752303423488, (29780797 : ℚ) / 1152921504606846976⟩]]

def state21 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q3.state21, box21⟩

end ABCFlow.N0ReturnTangent.Q3
