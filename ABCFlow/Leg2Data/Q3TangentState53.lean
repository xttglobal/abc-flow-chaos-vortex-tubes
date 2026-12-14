/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3State53
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def box53 : Fin 2 → JetChecker.Box := ![![⟨(-838837129 : ℚ) / 1152921504606846976, (838837125 : ℚ) / 1152921504606846976⟩, ⟨(-60065603 : ℚ) / 288230376151711744, (15016401 : ℚ) / 72057594037927936⟩, ⟨(-206475531 : ℚ) / 1152921504606846976, (206475529 : ℚ) / 1152921504606846976⟩], ![⟨(-14822584791 : ℚ) / 288230376151711744, (29645169255 : ℚ) / 576460752303423488⟩, ⟨(-931834025 : ℚ) / 288230376151711744, (3727336093 : ℚ) / 1152921504606846976⟩, ⟨(-2689121281 : ℚ) / 1152921504606846976, (2626095 : ℚ) / 1125899906842624⟩]]

def state53 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q3.state53, box53⟩

end ABCFlow.Leg2Tangent.Q3
