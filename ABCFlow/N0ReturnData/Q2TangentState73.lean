/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2State73
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def box73 : Fin 2 → JetChecker.Box := ![![⟨(-25358955 : ℚ) / 1125899906842624, (12983784527 : ℚ) / 576460752303423488⟩, ⟨(-8676019067 : ℚ) / 288230376151711744, (34704076259 : ℚ) / 1152921504606846976⟩, ⟨(-26515064171 : ℚ) / 1152921504606846976, (6628766043 : ℚ) / 288230376151711744⟩], ![⟨(-248495618205 : ℚ) / 1152921504606846976, (124247809261 : ℚ) / 576460752303423488⟩, ⟨(-67811903547 : ℚ) / 288230376151711744, (16952975887 : ℚ) / 72057594037927936⟩, ⟨(-205946401191 : ℚ) / 1152921504606846976, (102973200597 : ℚ) / 576460752303423488⟩]]

def state73 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q2.state73, box73⟩

end ABCFlow.N0ReturnTangent.Q2
