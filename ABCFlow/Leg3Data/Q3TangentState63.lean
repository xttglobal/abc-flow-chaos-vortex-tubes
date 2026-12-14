/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3State63
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def box63 : Fin 2 → JetChecker.Box := ![![⟨(-7721852981 : ℚ) / 1152921504606846976, (7721853895 : ℚ) / 1152921504606846976⟩, ⟨(-2708732577 : ℚ) / 576460752303423488, (5417465159 : ℚ) / 1152921504606846976⟩, ⟨(-5742009679 : ℚ) / 1152921504606846976, (1435502419 : ℚ) / 288230376151711744⟩], ![⟨(-200281516253 : ℚ) / 1152921504606846976, (200281514065 : ℚ) / 1152921504606846976⟩, ⟨(-13307308521 : ℚ) / 288230376151711744, (6653654259 : ℚ) / 144115188075855872⟩, ⟨(-55843428387 : ℚ) / 1152921504606846976, (27921714191 : ℚ) / 576460752303423488⟩]]

def state63 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q3.state63, box63⟩

end ABCFlow.Leg3Tangent.Q3
