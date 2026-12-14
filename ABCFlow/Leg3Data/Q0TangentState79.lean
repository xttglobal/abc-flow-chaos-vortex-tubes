/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0State79
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def box79 : Fin 2 → JetChecker.Box := ![![⟨(-62969572873 : ℚ) / 1152921504606846976, (31484786343 : ℚ) / 576460752303423488⟩, ⟨(-30680871523 : ℚ) / 1152921504606846976, (15340435757 : ℚ) / 576460752303423488⟩, ⟨(-23720585537 : ℚ) / 576460752303423488, (2965073193 : ℚ) / 72057594037927936⟩], ![⟨(-302054199995 : ℚ) / 576460752303423488, (294974805 : ℚ) / 562949953421312⟩, ⟨(-275057221475 : ℚ) / 1152921504606846976, (68764305371 : ℚ) / 288230376151711744⟩, ⟨(-423933420573 : ℚ) / 1152921504606846976, (423933420575 : ℚ) / 1152921504606846976⟩]]

def state79 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q0.state79, box79⟩

end ABCFlow.Leg3Tangent.Q0
