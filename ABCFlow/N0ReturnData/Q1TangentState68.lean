/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1State68
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def box68 : Fin 2 → JetChecker.Box := ![![⟨(-6896720825 : ℚ) / 576460752303423488, (13793442321 : ℚ) / 1152921504606846976⟩, ⟨(-17670031597 : ℚ) / 1152921504606846976, (8835015803 : ℚ) / 576460752303423488⟩, ⟨(-15992824197 : ℚ) / 1152921504606846976, (15992824195 : ℚ) / 1152921504606846976⟩], ![⟨(-5943381725 : ℚ) / 36028797018963968, (47547054021 : ℚ) / 288230376151711744⟩, ⟨(-139322710697 : ℚ) / 1152921504606846976, (69661355351 : ℚ) / 576460752303423488⟩, ⟨(-125319532911 : ℚ) / 1152921504606846976, (125319532913 : ℚ) / 1152921504606846976⟩]]

def state68 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q1.state68, box68⟩

end ABCFlow.N0ReturnTangent.Q1
