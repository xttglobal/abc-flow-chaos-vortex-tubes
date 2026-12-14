/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2State30
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def box30 : Fin 2 → JetChecker.Box := ![![⟨(-3793145 : ℚ) / 1152921504606846976, (1896573 : ℚ) / 576460752303423488⟩, ⟨(-1292211 : ℚ) / 576460752303423488, (1292209 : ℚ) / 576460752303423488⟩, ⟨(-640781 : ℚ) / 1152921504606846976, (160195 : ℚ) / 288230376151711744⟩], ![⟨(-932656665 : ℚ) / 1152921504606846976, (466328335 : ℚ) / 576460752303423488⟩, ⟨(-301250507 : ℚ) / 576460752303423488, (602501011 : ℚ) / 1152921504606846976⟩, ⟨(-56447105 : ℚ) / 576460752303423488, (112894209 : ℚ) / 1152921504606846976⟩]]

def state30 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q2.state30, box30⟩

end ABCFlow.Leg4Tangent.Q2
