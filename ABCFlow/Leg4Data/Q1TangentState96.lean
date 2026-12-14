/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1State96
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def box96 : Fin 2 → JetChecker.Box := ![![⟨(-346290611217 : ℚ) / 576460752303423488, (346290613953 : ℚ) / 576460752303423488⟩, ⟨(-80420877481 : ℚ) / 1152921504606846976, (80420877485 : ℚ) / 1152921504606846976⟩, ⟨(-29135568341 : ℚ) / 576460752303423488, (14567784171 : ℚ) / 288230376151711744⟩], ![⟨(-5897769319885 : ℚ) / 1152921504606846976, (1474442328243 : ℚ) / 288230376151711744⟩, ⟨(-644523894729 : ℚ) / 1152921504606846976, (644523894725 : ℚ) / 1152921504606846976⟩, ⟨(-115476459383 : ℚ) / 288230376151711744, (461905837535 : ℚ) / 1152921504606846976⟩]]

def state96 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q1.state96, box96⟩

end ABCFlow.Leg4Tangent.Q1
