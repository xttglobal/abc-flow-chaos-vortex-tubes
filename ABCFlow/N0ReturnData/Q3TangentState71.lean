/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3State71
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def box71 : Fin 2 → JetChecker.Box := ![![⟨(-18312537157 : ℚ) / 1152921504606846976, (2289067177 : ℚ) / 144115188075855872⟩, ⟨(-29022291831 : ℚ) / 1152921504606846976, (14511145923 : ℚ) / 576460752303423488⟩, ⟨(-11416772085 : ℚ) / 576460752303423488, (2854193021 : ℚ) / 144115188075855872⟩], ![⟨(-200380084755 : ℚ) / 1152921504606846976, (200380083901 : ℚ) / 1152921504606846976⟩, ⟨(-113793484857 : ℚ) / 576460752303423488, (227586969695 : ℚ) / 1152921504606846976⟩, ⟨(-177893726189 : ℚ) / 1152921504606846976, (177893726189 : ℚ) / 1152921504606846976⟩]]

def state71 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q3.state71, box71⟩

end ABCFlow.N0ReturnTangent.Q3
