/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1State103
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def box103 : Fin 2 → JetChecker.Box := ![![⟨(-42300342889 : ℚ) / 72057594037927936, (676805491249 : ℚ) / 1152921504606846976⟩, ⟨(-165024459965 : ℚ) / 1152921504606846976, (41256114993 : ℚ) / 288230376151711744⟩, ⟨(-38142362711 : ℚ) / 576460752303423488, (4767795339 : ℚ) / 72057594037927936⟩], ![⟨(-2829467702729 : ℚ) / 576460752303423488, (5658935399113 : ℚ) / 1152921504606846976⟩, ⟨(-1194015847325 : ℚ) / 1152921504606846976, (149251980915 : ℚ) / 144115188075855872⟩, ⟨(-32612424485 : ℚ) / 72057594037927936, (521798791761 : ℚ) / 1152921504606846976⟩]]

def state103 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q1.state103, box103⟩

end ABCFlow.Leg4Tangent.Q1
