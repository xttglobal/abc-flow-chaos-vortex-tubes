/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1State101
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def box101 : Fin 2 → JetChecker.Box := ![![⟨(-977333341201 : ℚ) / 1152921504606846976, (488666666299 : ℚ) / 576460752303423488⟩, ⟨(-43189453811 : ℚ) / 288230376151711744, (172757815249 : ℚ) / 1152921504606846976⟩, ⟨(-50820569611 : ℚ) / 576460752303423488, (101641139219 : ℚ) / 1152921504606846976⟩], ![⟨(-7613767571539 : ℚ) / 1152921504606846976, (3806883786235 : ℚ) / 576460752303423488⟩, ⟨(-1193322902879 : ℚ) / 1152921504606846976, (596661451437 : ℚ) / 576460752303423488⟩, ⟨(-333793384501 : ℚ) / 576460752303423488, (166896692251 : ℚ) / 288230376151711744⟩]]

def state101 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q1.state101, box101⟩

end ABCFlow.Leg7Tangent.Q1
