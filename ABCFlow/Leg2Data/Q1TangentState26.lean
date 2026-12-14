/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1State26
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def box26 : Fin 2 → JetChecker.Box := ![![⟨(-60299 : ℚ) / 36028797018963968, (964781 : ℚ) / 576460752303423488⟩, ⟨(-1493681 : ℚ) / 1152921504606846976, (373417 : ℚ) / 288230376151711744⟩, ⟨(-74435 : ℚ) / 288230376151711744, (74435 : ℚ) / 288230376151711744⟩], ![⟨(-454326787 : ℚ) / 1152921504606846976, (113581695 : ℚ) / 288230376151711744⟩, ⟨(-87154549 : ℚ) / 288230376151711744, (21788637 : ℚ) / 72057594037927936⟩, ⟨(-7517437 : ℚ) / 144115188075855872, (60139495 : ℚ) / 1152921504606846976⟩]]

def state26 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q1.state26, box26⟩

end ABCFlow.Leg2Tangent.Q1
