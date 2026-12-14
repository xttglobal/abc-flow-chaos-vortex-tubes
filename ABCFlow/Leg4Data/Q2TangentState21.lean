/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2State21
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def box21 : Fin 2 → JetChecker.Box := ![![⟨(-166013 : ℚ) / 288230376151711744, (166013 : ℚ) / 288230376151711744⟩, ⟨(-134833 : ℚ) / 288230376151711744, (269665 : ℚ) / 576460752303423488⟩, ⟨(-55455 : ℚ) / 576460752303423488, (110909 : ℚ) / 1152921504606846976⟩], ![⟨(-186895413 : ℚ) / 1152921504606846976, (93447709 : ℚ) / 576460752303423488⟩, ⟨(-151952895 : ℚ) / 1152921504606846976, (75976447 : ℚ) / 576460752303423488⟩, ⟨(-14774955 : ℚ) / 576460752303423488, (29549909 : ℚ) / 1152921504606846976⟩]]

def state21 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q2.state21, box21⟩

end ABCFlow.Leg4Tangent.Q2
