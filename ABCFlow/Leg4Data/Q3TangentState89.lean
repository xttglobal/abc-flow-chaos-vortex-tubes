/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3State89
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def box89 : Fin 2 → JetChecker.Box := ![![⟨(-313330734279 : ℚ) / 1152921504606846976, (156665365747 : ℚ) / 576460752303423488⟩, ⟨(-81130607379 : ℚ) / 1152921504606846976, (40565303691 : ℚ) / 576460752303423488⟩, ⟨(-54955785299 : ℚ) / 1152921504606846976, (27477892647 : ℚ) / 576460752303423488⟩], ![⟨(-2690305185935 : ℚ) / 1152921504606846976, (1345152593861 : ℚ) / 576460752303423488⟩, ⟨(-663442899095 : ℚ) / 1152921504606846976, (165860724775 : ℚ) / 288230376151711744⟩, ⟨(-56119695431 : ℚ) / 144115188075855872, (224478781721 : ℚ) / 576460752303423488⟩]]

def state89 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q3.state89, box89⟩

end ABCFlow.Leg4Tangent.Q3
