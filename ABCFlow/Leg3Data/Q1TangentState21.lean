/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1State21
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def box21 : Fin 2 → JetChecker.Box := ![![⟨(-354089 : ℚ) / 576460752303423488, (22131 : ℚ) / 36028797018963968⟩, ⟨(-574991 : ℚ) / 1152921504606846976, (574989 : ℚ) / 1152921504606846976⟩, ⟨(-118213 : ℚ) / 1152921504606846976, (118213 : ℚ) / 1152921504606846976⟩], ![⟨(-46938529 : ℚ) / 288230376151711744, (23469265 : ℚ) / 144115188075855872⟩, ⟨(-152609341 : ℚ) / 1152921504606846976, (76304673 : ℚ) / 576460752303423488⟩, ⟨(-14843583 : ℚ) / 576460752303423488, (29687165 : ℚ) / 1152921504606846976⟩]]

def state21 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q1.state21, box21⟩

end ABCFlow.Leg3Tangent.Q1
