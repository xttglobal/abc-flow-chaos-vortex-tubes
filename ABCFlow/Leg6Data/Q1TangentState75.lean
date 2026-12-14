/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State75
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box75 : Fin 2 → JetChecker.Box := ![![⟨(-2351180243 : ℚ) / 1152921504606846976, (2351180227 : ℚ) / 1152921504606846976⟩, ⟨(-464363201 : ℚ) / 576460752303423488, (464363201 : ℚ) / 576460752303423488⟩, ⟨(-432026301 : ℚ) / 576460752303423488, (864052591 : ℚ) / 1152921504606846976⟩], ![⟨(-28694873369 : ℚ) / 576460752303423488, (57389746639 : ℚ) / 1152921504606846976⟩, ⟨(-1852870159 : ℚ) / 144115188075855872, (14822961281 : ℚ) / 1152921504606846976⟩, ⟨(-13814624315 : ℚ) / 1152921504606846976, (3453656081 : ℚ) / 288230376151711744⟩]]

def state75 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state75, box75⟩

end ABCFlow.Leg6Tangent.Q1
