/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2State70
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def box70 : Fin 2 → JetChecker.Box := ![![⟨(-14272448149 : ℚ) / 1152921504606846976, (14272449187 : ℚ) / 1152921504606846976⟩, ⟨(-11179999159 : ℚ) / 576460752303423488, (22359998319 : ℚ) / 1152921504606846976⟩, ⟨(-18207268947 : ℚ) / 1152921504606846976, (2275908619 : ℚ) / 144115188075855872⟩], ![⟨(-185022192285 : ℚ) / 1152921504606846976, (185022192237 : ℚ) / 1152921504606846976⟩, ⟨(-94988168721 : ℚ) / 576460752303423488, (94988168721 : ℚ) / 576460752303423488⟩, ⟨(-153665642393 : ℚ) / 1152921504606846976, (153665642391 : ℚ) / 1152921504606846976⟩]]

def state70 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q2.state70, box70⟩

end ABCFlow.Leg2Tangent.Q2
