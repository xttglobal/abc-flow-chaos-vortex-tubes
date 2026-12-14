/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State17
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box17 : Fin 2 → JetChecker.Box := ![![⟨(-370415 : ℚ) / 576460752303423488, (740829 : ℚ) / 1152921504606846976⟩, ⟨(-1001413 : ℚ) / 1152921504606846976, (250353 : ℚ) / 288230376151711744⟩, ⟨(-137689 : ℚ) / 576460752303423488, (275379 : ℚ) / 1152921504606846976⟩], ![⟨(-8002981 : ℚ) / 1152921504606846976, (250093 : ℚ) / 36028797018963968⟩, ⟨(-1334561 : ℚ) / 144115188075855872, (10676479 : ℚ) / 1152921504606846976⟩, ⟨(-3230999 : ℚ) / 1152921504606846976, (3230999 : ℚ) / 1152921504606846976⟩]]

def state17 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state17, box17⟩

end ABCFlow.Leg6Tangent.Q0
