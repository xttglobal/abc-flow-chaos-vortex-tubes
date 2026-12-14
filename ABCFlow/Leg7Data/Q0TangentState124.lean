/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0State124
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def box124 : Fin 2 → JetChecker.Box := ![![⟨(-2532392994223 : ℚ) / 576460752303423488, (5064785986587 : ℚ) / 1152921504606846976⟩, ⟨(-645351137831 : ℚ) / 576460752303423488, (1290702275621 : ℚ) / 1152921504606846976⟩, ⟨(-233535145225 : ℚ) / 576460752303423488, (467070290429 : ℚ) / 1152921504606846976⟩], ![⟨(-32276245014833 : ℚ) / 1152921504606846976, (16138122507403 : ℚ) / 576460752303423488⟩, ⟨(-8071596299177 : ℚ) / 1152921504606846976, (4035798149611 : ℚ) / 576460752303423488⟩, ⟨(-2876639547707 : ℚ) / 1152921504606846976, (1438319773869 : ℚ) / 576460752303423488⟩]]

def state124 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q0.state124, box124⟩

end ABCFlow.Leg7Tangent.Q0
