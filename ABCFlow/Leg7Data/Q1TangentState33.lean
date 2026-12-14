/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1State33
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def box33 : Fin 2 → JetChecker.Box := ![![⟨(-9465815 : ℚ) / 1152921504606846976, (9465743 : ℚ) / 1152921504606846976⟩, ⟨(-5602803 : ℚ) / 1152921504606846976, (2801381 : ℚ) / 576460752303423488⟩, ⟨(-420351 : ℚ) / 288230376151711744, (420351 : ℚ) / 288230376151711744⟩], ![⟨(-1705177029 : ℚ) / 1152921504606846976, (1705177037 : ℚ) / 1152921504606846976⟩, ⟨(-916093679 : ℚ) / 1152921504606846976, (916093681 : ℚ) / 1152921504606846976⟩, ⟨(-197283729 : ℚ) / 1152921504606846976, (12330233 : ℚ) / 72057594037927936⟩]]

def state33 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q1.state33, box33⟩

end ABCFlow.Leg7Tangent.Q1
