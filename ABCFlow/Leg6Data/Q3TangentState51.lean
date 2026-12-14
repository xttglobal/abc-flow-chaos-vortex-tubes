/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State51
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box51 : Fin 2 → JetChecker.Box := ![![⟨(-523299243 : ℚ) / 1152921504606846976, (523299195 : ℚ) / 1152921504606846976⟩, ⟨(-1881677 : ℚ) / 36028797018963968, (15053417 : ℚ) / 288230376151711744⟩, ⟨(-135910171 : ℚ) / 1152921504606846976, (135910159 : ℚ) / 1152921504606846976⟩], ![⟨(-7917076827 : ℚ) / 576460752303423488, (15834153667 : ℚ) / 1152921504606846976⟩, ⟨(-914854003 : ℚ) / 576460752303423488, (1829708007 : ℚ) / 1152921504606846976⟩, ⟨(-1052020317 : ℚ) / 288230376151711744, (526010159 : ℚ) / 144115188075855872⟩]]

def state51 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state51, box51⟩

end ABCFlow.Leg6Tangent.Q3
