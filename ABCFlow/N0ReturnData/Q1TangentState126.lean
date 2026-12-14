/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1State126
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def box126 : Fin 2 → JetChecker.Box := ![![⟨(-5317345805833 : ℚ) / 1152921504606846976, (5317345806883 : ℚ) / 1152921504606846976⟩, ⟨(-96240877849 : ℚ) / 144115188075855872, (96240877847 : ℚ) / 144115188075855872⟩, ⟨(-27193581709 : ℚ) / 144115188075855872, (217548653659 : ℚ) / 1152921504606846976⟩], ![⟨(-34482861379065 : ℚ) / 1152921504606846976, (34482861380227 : ℚ) / 1152921504606846976⟩, ⟨(-4895472222137 : ℚ) / 1152921504606846976, (4895472222163 : ℚ) / 1152921504606846976⟩, ⟨(-680582553365 : ℚ) / 576460752303423488, (1361165106745 : ℚ) / 1152921504606846976⟩]]

def state126 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q1.state126, box126⟩

end ABCFlow.N0ReturnTangent.Q1
