/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State100
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box100 : Fin 2 → JetChecker.Box := ![![⟨(-27979832789 : ℚ) / 1152921504606846976, (27979832619 : ℚ) / 1152921504606846976⟩, ⟨(-26925128887 : ℚ) / 1152921504606846976, (26925128875 : ℚ) / 1152921504606846976⟩, ⟨(-257142905 : ℚ) / 1152921504606846976, (257142903 : ℚ) / 1152921504606846976⟩], ![⟨(-469920442299 : ℚ) / 1152921504606846976, (7342506911 : ℚ) / 18014398509481984⟩, ⟨(-430200763053 : ℚ) / 1152921504606846976, (430200763015 : ℚ) / 1152921504606846976⟩, ⟨(-3925776131 : ℚ) / 1152921504606846976, (981444033 : ℚ) / 288230376151711744⟩]]

def state100 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state100, box100⟩

end ABCFlow.Leg6Tangent.Q3
