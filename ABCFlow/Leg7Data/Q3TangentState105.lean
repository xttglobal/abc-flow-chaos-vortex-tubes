/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3State105
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def box105 : Fin 2 → JetChecker.Box := ![![⟨(-355134247347 : ℚ) / 576460752303423488, (710268493961 : ℚ) / 1152921504606846976⟩, ⟨(-339220932707 : ℚ) / 1152921504606846976, (339220932715 : ℚ) / 1152921504606846976⟩, ⟨(-18595729417 : ℚ) / 144115188075855872, (74382917669 : ℚ) / 576460752303423488⟩], ![⟨(-5463200775441 : ℚ) / 1152921504606846976, (341450048629 : ℚ) / 72057594037927936⟩, ⟨(-2260679890919 : ℚ) / 1152921504606846976, (2260679890893 : ℚ) / 1152921504606846976⟩, ⟨(-116869386841 : ℚ) / 144115188075855872, (467477547371 : ℚ) / 576460752303423488⟩]]

def state105 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q3.state105, box105⟩

end ABCFlow.Leg7Tangent.Q3
