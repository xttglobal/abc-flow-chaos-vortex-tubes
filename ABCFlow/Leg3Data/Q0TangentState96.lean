/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0State96
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def box96 : Fin 2 → JetChecker.Box := ![![⟨(-574197952661 : ℚ) / 1152921504606846976, (287098975825 : ℚ) / 576460752303423488⟩, ⟨(-8239020433 : ℚ) / 144115188075855872, (8239020431 : ℚ) / 144115188075855872⟩, ⟨(-49261020975 : ℚ) / 1152921504606846976, (24630510495 : ℚ) / 576460752303423488⟩], ![⟨(-5336473883825 : ℚ) / 1152921504606846976, (2668236943737 : ℚ) / 576460752303423488⟩, ⟨(-142197642103 : ℚ) / 288230376151711744, (17774705263 : ℚ) / 36028797018963968⟩, ⟨(-417837369039 : ℚ) / 1152921504606846976, (104459342259 : ℚ) / 288230376151711744⟩]]

def state96 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q0.state96, box96⟩

end ABCFlow.Leg3Tangent.Q0
