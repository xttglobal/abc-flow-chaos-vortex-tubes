/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0State26
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def box26 : Fin 2 → JetChecker.Box := ![![⟨(-420963 : ℚ) / 288230376151711744, (210481 : ℚ) / 144115188075855872⟩, ⟨(-163049 : ℚ) / 144115188075855872, (652189 : ℚ) / 576460752303423488⟩, ⟨(-130169 : ℚ) / 576460752303423488, (16271 : ℚ) / 72057594037927936⟩], ![⟨(-113010507 : ℚ) / 288230376151711744, (452042025 : ℚ) / 1152921504606846976⟩, ⟨(-86776193 : ℚ) / 288230376151711744, (173552383 : ℚ) / 576460752303423488⟩, ⟨(-14990871 : ℚ) / 288230376151711744, (59963485 : ℚ) / 1152921504606846976⟩]]

def state26 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q0.state26, box26⟩

end ABCFlow.Leg4Tangent.Q0
