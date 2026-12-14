/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1State70
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def box70 : Fin 2 → JetChecker.Box := ![![⟨(-14353378499 : ℚ) / 1152921504606846976, (14353380427 : ℚ) / 1152921504606846976⟩, ⟨(-10464464241 : ℚ) / 576460752303423488, (1308058031 : ℚ) / 72057594037927936⟩, ⟨(-18373451575 : ℚ) / 1152921504606846976, (2296681447 : ℚ) / 144115188075855872⟩], ![⟨(-208531001301 : ℚ) / 1152921504606846976, (208530998835 : ℚ) / 1152921504606846976⟩, ⟨(-173460625635 : ℚ) / 1152921504606846976, (173460625627 : ℚ) / 1152921504606846976⟩, ⟨(-75662687507 : ℚ) / 576460752303423488, (151325375015 : ℚ) / 1152921504606846976⟩]]

def state70 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q1.state70, box70⟩

end ABCFlow.Leg4Tangent.Q1
