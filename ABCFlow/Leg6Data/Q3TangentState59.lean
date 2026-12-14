/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State59
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box59 : Fin 2 → JetChecker.Box := ![![⟨(-848169749 : ℚ) / 576460752303423488, (424084837 : ℚ) / 288230376151711744⟩, ⟨(-1125379 : ℚ) / 18014398509481984, (72024257 : ℚ) / 1152921504606846976⟩, ⟨(-19657801 : ℚ) / 288230376151711744, (78631201 : ℚ) / 1152921504606846976⟩], ![⟨(-51053767543 : ℚ) / 1152921504606846976, (51053767583 : ℚ) / 1152921504606846976⟩, ⟨(-491595077 : ℚ) / 288230376151711744, (491595077 : ℚ) / 288230376151711744⟩, ⟨(-1090786685 : ℚ) / 576460752303423488, (2181573373 : ℚ) / 1152921504606846976⟩]]

def state59 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state59, box59⟩

end ABCFlow.Leg6Tangent.Q3
