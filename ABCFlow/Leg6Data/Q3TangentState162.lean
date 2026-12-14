/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State162
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box162 : Fin 2 → JetChecker.Box := ![![⟨(-905088141295 : ℚ) / 288230376151711744, (3620352561799 : ℚ) / 1152921504606846976⟩, ⟨(-597419285623 : ℚ) / 1152921504606846976, (597419285629 : ℚ) / 1152921504606846976⟩, ⟨(-74858043623 : ℚ) / 288230376151711744, (9357255453 : ℚ) / 36028797018963968⟩], ![⟨(-18154683660797 : ℚ) / 576460752303423488, (9077341830209 : ℚ) / 288230376151711744⟩, ⟨(-1667537232961 : ℚ) / 576460752303423488, (833768616477 : ℚ) / 288230376151711744⟩, ⟨(-765482626895 : ℚ) / 576460752303423488, (765482626895 : ℚ) / 576460752303423488⟩]]

def state162 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state162, box162⟩

end ABCFlow.Leg6Tangent.Q3
