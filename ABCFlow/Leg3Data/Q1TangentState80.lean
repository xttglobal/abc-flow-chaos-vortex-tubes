/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1State80
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def box80 : Fin 2 → JetChecker.Box := ![![⟨(-36762021467 : ℚ) / 576460752303423488, (36762021719 : ℚ) / 576460752303423488⟩, ⟨(-32484351121 : ℚ) / 1152921504606846976, (2030271945 : ℚ) / 72057594037927936⟩, ⟨(-6415480103 : ℚ) / 144115188075855872, (25661920413 : ℚ) / 576460752303423488⟩], ![⟨(-701407768119 : ℚ) / 1152921504606846976, (10959496385 : ℚ) / 18014398509481984⟩, ⟨(-145672228313 : ℚ) / 576460752303423488, (291344456625 : ℚ) / 1152921504606846976⟩, ⟨(-459127893629 : ℚ) / 1152921504606846976, (459127893629 : ℚ) / 1152921504606846976⟩]]

def state80 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q1.state80, box80⟩

end ABCFlow.Leg3Tangent.Q1
