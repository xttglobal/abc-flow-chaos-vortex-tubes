/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1State41
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def box41 : Fin 2 → JetChecker.Box := ![![⟨(-806833 : ℚ) / 18014398509481984, (51637409 : ℚ) / 1152921504606846976⟩, ⟨(-13063649 : ℚ) / 1152921504606846976, (408239 : ℚ) / 36028797018963968⟩, ⟨(-7676171 : ℚ) / 1152921504606846976, (3838085 : ℚ) / 576460752303423488⟩], ![⟨(-120829347 : ℚ) / 18014398509481984, (7733078305 : ℚ) / 1152921504606846976⟩, ⟨(-1192489719 : ℚ) / 1152921504606846976, (4658163 : ℚ) / 4503599627370496⟩, ⟨(-409237677 : ℚ) / 1152921504606846976, (102309419 : ℚ) / 288230376151711744⟩]]

def state41 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q1.state41, box41⟩

end ABCFlow.Leg3Tangent.Q1
