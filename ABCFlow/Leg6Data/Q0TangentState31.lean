/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State31
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box31 : Fin 2 → JetChecker.Box := ![![⟨(-17878483 : ℚ) / 576460752303423488, (35756961 : ℚ) / 1152921504606846976⟩, ⟨(-12619669 : ℚ) / 576460752303423488, (25239337 : ℚ) / 1152921504606846976⟩, ⟨(-20994321 : ℚ) / 1152921504606846976, (20994321 : ℚ) / 1152921504606846976⟩], ![⟨(-790087017 : ℚ) / 1152921504606846976, (790086981 : ℚ) / 1152921504606846976⟩, ⟨(-633919191 : ℚ) / 1152921504606846976, (316959589 : ℚ) / 576460752303423488⟩, ⟨(-282001101 : ℚ) / 576460752303423488, (564002195 : ℚ) / 1152921504606846976⟩]]

def state31 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state31, box31⟩

end ABCFlow.Leg6Tangent.Q0
