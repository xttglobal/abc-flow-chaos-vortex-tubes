/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State30
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box30 : Fin 2 → JetChecker.Box := ![![⟨(-31928603 : ℚ) / 1152921504606846976, (15964299 : ℚ) / 576460752303423488⟩, ⟨(-10295989 : ℚ) / 576460752303423488, (20591977 : ℚ) / 1152921504606846976⟩, ⟨(-17609059 : ℚ) / 1152921504606846976, (17609059 : ℚ) / 1152921504606846976⟩], ![⟨(-330234199 : ℚ) / 576460752303423488, (660468361 : ℚ) / 1152921504606846976⟩, ⟨(-30440995 : ℚ) / 72057594037927936, (121763977 : ℚ) / 288230376151711744⟩, ⟨(-56152769 : ℚ) / 144115188075855872, (224611073 : ℚ) / 576460752303423488⟩]]

def state30 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state30, box30⟩

end ABCFlow.Leg6Tangent.Q0
