/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1State17
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def box17 : Fin 2 → JetChecker.Box := ![![⟨(-369425 : ℚ) / 1152921504606846976, (23089 : ℚ) / 72057594037927936⟩, ⟨(-17447 : ℚ) / 72057594037927936, (34895 : ℚ) / 144115188075855872⟩, ⟨(-42819 : ℚ) / 576460752303423488, (85641 : ℚ) / 1152921504606846976⟩], ![⟨(-26499851 : ℚ) / 288230376151711744, (105999405 : ℚ) / 1152921504606846976⟩, ⟨(-5009593 : ℚ) / 72057594037927936, (10019185 : ℚ) / 144115188075855872⟩, ⟨(-24348985 : ℚ) / 1152921504606846976, (12174491 : ℚ) / 576460752303423488⟩]]

def state17 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q1.state17, box17⟩

end ABCFlow.Leg4Tangent.Q1
