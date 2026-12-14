/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State33
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box33 : Fin 2 → JetChecker.Box := ![![⟨(-22559157 : ℚ) / 576460752303423488, (45118309 : ℚ) / 1152921504606846976⟩, ⟨(-18070463 : ℚ) / 576460752303423488, (36140925 : ℚ) / 1152921504606846976⟩, ⟨(-26915661 : ℚ) / 1152921504606846976, (6728915 : ℚ) / 288230376151711744⟩], ![⟨(-1109726753 : ℚ) / 1152921504606846976, (2167435 : ℚ) / 2251799813685248⟩, ⟨(-492586485 : ℚ) / 576460752303423488, (985172955 : ℚ) / 1152921504606846976⟩, ⟨(-779823739 : ℚ) / 1152921504606846976, (779823735 : ℚ) / 1152921504606846976⟩]]

def state33 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state33, box33⟩

end ABCFlow.Leg6Tangent.Q0
