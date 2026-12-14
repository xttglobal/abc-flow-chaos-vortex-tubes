/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1State88
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def box88 : Fin 2 → JetChecker.Box := ![![⟨(-71680661791 : ℚ) / 288230376151711744, (286722646067 : ℚ) / 1152921504606846976⟩, ⟨(-17100977623 : ℚ) / 288230376151711744, (68403910483 : ℚ) / 1152921504606846976⟩, ⟨(-42968340441 : ℚ) / 1152921504606846976, (10742085111 : ℚ) / 288230376151711744⟩], ![⟨(-2515021049173 : ℚ) / 1152921504606846976, (2515021048403 : ℚ) / 1152921504606846976⟩, ⟨(-286359257127 : ℚ) / 576460752303423488, (8948726785 : ℚ) / 18014398509481984⟩, ⟨(-359243179369 : ℚ) / 1152921504606846976, (179621589687 : ℚ) / 576460752303423488⟩]]

def state88 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q1.state88, box88⟩

end ABCFlow.Leg2Tangent.Q1
