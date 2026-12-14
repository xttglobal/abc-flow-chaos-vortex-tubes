/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1State42
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def box42 : Fin 2 → JetChecker.Box := ![![⟨(-17284745 : ℚ) / 288230376151711744, (69138889 : ℚ) / 1152921504606846976⟩, ⟨(-8212643 : ℚ) / 576460752303423488, (4106319 : ℚ) / 288230376151711744⟩, ⟨(-10372123 : ℚ) / 1152921504606846976, (2593031 : ℚ) / 288230376151711744⟩], ![⟨(-9204484017 : ℚ) / 1152921504606846976, (575280247 : ℚ) / 72057594037927936⟩, ⟨(-308879967 : ℚ) / 288230376151711744, (1235519863 : ℚ) / 1152921504606846976⟩, ⟨(-227602791 : ℚ) / 576460752303423488, (227602791 : ℚ) / 576460752303423488⟩]]

def state42 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q1.state42, box42⟩

end ABCFlow.Leg2Tangent.Q1
