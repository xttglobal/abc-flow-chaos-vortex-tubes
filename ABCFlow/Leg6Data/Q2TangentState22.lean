/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State22
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box22 : Fin 2 → JetChecker.Box := ![![⟨(-1056371 : ℚ) / 288230376151711744, (2112741 : ℚ) / 576460752303423488⟩, ⟨(-1789813 : ℚ) / 576460752303423488, (894905 : ℚ) / 288230376151711744⟩, ⟨(-1334805 : ℚ) / 1152921504606846976, (1334805 : ℚ) / 1152921504606846976⟩], ![⟨(-54359373 : ℚ) / 1152921504606846976, (54359377 : ℚ) / 1152921504606846976⟩, ⟨(-45905441 : ℚ) / 1152921504606846976, (11476359 : ℚ) / 288230376151711744⟩, ⟨(-9821217 : ℚ) / 576460752303423488, (9821217 : ℚ) / 576460752303423488⟩]]

def state22 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state22, box22⟩

end ABCFlow.Leg6Tangent.Q2
