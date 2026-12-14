/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3State21
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def box21 : Fin 2 → JetChecker.Box := ![![⟨(-354081 : ℚ) / 576460752303423488, (11065 : ℚ) / 18014398509481984⟩, ⟨(-574899 : ℚ) / 1152921504606846976, (71863 : ℚ) / 144115188075855872⟩, ⟨(-118229 : ℚ) / 1152921504606846976, (59115 : ℚ) / 576460752303423488⟩], ![⟨(-93872381 : ℚ) / 576460752303423488, (46936191 : ℚ) / 288230376151711744⟩, ⟨(-76291925 : ℚ) / 576460752303423488, (152583839 : ℚ) / 1152921504606846976⟩, ⟨(-29695737 : ℚ) / 1152921504606846976, (29695735 : ℚ) / 1152921504606846976⟩]]

def state21 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q3.state21, box21⟩

end ABCFlow.Leg3Tangent.Q3
