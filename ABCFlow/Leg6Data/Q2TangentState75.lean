/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State75
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box75 : Fin 2 → JetChecker.Box := ![![⟨(-2353267939 : ℚ) / 1152921504606846976, (2353267881 : ℚ) / 1152921504606846976⟩, ⟨(-930314925 : ℚ) / 1152921504606846976, (465157463 : ℚ) / 576460752303423488⟩, ⟨(-433145027 : ℚ) / 576460752303423488, (108286255 : ℚ) / 144115188075855872⟩], ![⟨(-57421672153 : ℚ) / 1152921504606846976, (28710836073 : ℚ) / 576460752303423488⟩, ⟨(-928038785 : ℚ) / 72057594037927936, (14848620557 : ℚ) / 1152921504606846976⟩, ⟨(-6925629911 : ℚ) / 576460752303423488, (13851259813 : ℚ) / 1152921504606846976⟩]]

def state75 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state75, box75⟩

end ABCFlow.Leg6Tangent.Q2
