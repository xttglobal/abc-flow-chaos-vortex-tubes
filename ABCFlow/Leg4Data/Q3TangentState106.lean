/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3State106
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def box106 : Fin 2 → JetChecker.Box := ![![⟨(-65413627729 : ℚ) / 144115188075855872, (32706813623 : ℚ) / 72057594037927936⟩, ⟨(-125469388699 : ℚ) / 576460752303423488, (125469388703 : ℚ) / 576460752303423488⟩, ⟨(-114180417389 : ℚ) / 1152921504606846976, (114180417389 : ℚ) / 1152921504606846976⟩], ![⟨(-2166709518353 : ℚ) / 576460752303423488, (2166709519593 : ℚ) / 576460752303423488⟩, ⟨(-1775203150851 : ℚ) / 1152921504606846976, (1775203150859 : ℚ) / 1152921504606846976⟩, ⟨(-47594099537 : ℚ) / 72057594037927936, (761505592591 : ℚ) / 1152921504606846976⟩]]

def state106 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q3.state106, box106⟩

end ABCFlow.Leg4Tangent.Q3
