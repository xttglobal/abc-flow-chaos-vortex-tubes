/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2State34
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def box34 : Fin 2 → JetChecker.Box := ![![⟨(-1517757 : ℚ) / 144115188075855872, (12142009 : ℚ) / 1152921504606846976⟩, ⟨(-2890803 : ℚ) / 576460752303423488, (361349 : ℚ) / 72057594037927936⟩, ⟨(-1946431 : ℚ) / 1152921504606846976, (1946429 : ℚ) / 1152921504606846976⟩], ![⟨(-1060523445 : ℚ) / 576460752303423488, (530261727 : ℚ) / 288230376151711744⟩, ⟨(-436819027 : ℚ) / 576460752303423488, (436819029 : ℚ) / 576460752303423488⟩, ⟨(-97975963 : ℚ) / 576460752303423488, (97975963 : ℚ) / 576460752303423488⟩]]

def state34 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q2.state34, box34⟩

end ABCFlow.N0ReturnTangent.Q2
