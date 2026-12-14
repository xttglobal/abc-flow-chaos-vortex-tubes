/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2State30
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def box30 : Fin 2 → JetChecker.Box := ![![⟨(-2172421 : ℚ) / 576460752303423488, (4344863 : ℚ) / 1152921504606846976⟩, ⟨(-2958275 : ℚ) / 1152921504606846976, (2958287 : ℚ) / 1152921504606846976⟩, ⟨(-366629 : ℚ) / 576460752303423488, (366629 : ℚ) / 576460752303423488⟩], ![⟨(-936933819 : ℚ) / 1152921504606846976, (936933819 : ℚ) / 1152921504606846976⟩, ⟨(-302378415 : ℚ) / 576460752303423488, (151189207 : ℚ) / 288230376151711744⟩, ⟨(-56616811 : ℚ) / 576460752303423488, (113233619 : ℚ) / 1152921504606846976⟩]]

def state30 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q2.state30, box30⟩

end ABCFlow.Leg2Tangent.Q2
