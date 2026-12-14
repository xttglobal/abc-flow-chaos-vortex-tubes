/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2State83
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def box83 : Fin 2 → JetChecker.Box := ![![⟨(-63801063999 : ℚ) / 576460752303423488, (127602128055 : ℚ) / 1152921504606846976⟩, ⟨(-52158259125 : ℚ) / 1152921504606846976, (52158259123 : ℚ) / 1152921504606846976⟩, ⟨(-71209647561 : ℚ) / 1152921504606846976, (17802411891 : ℚ) / 288230376151711744⟩], ![⟨(-1105418282433 : ℚ) / 1152921504606846976, (552709141285 : ℚ) / 576460752303423488⟩, ⟨(-213416769221 : ℚ) / 576460752303423488, (26677096153 : ℚ) / 72057594037927936⟩, ⟨(-581765377827 : ℚ) / 1152921504606846976, (581765377817 : ℚ) / 1152921504606846976⟩]]

def state83 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q2.state83, box83⟩

end ABCFlow.Leg4Tangent.Q2
