/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3State106
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def box106 : Fin 2 → JetChecker.Box := ![![⟨(-334948115283 : ℚ) / 1152921504606846976, (334948116081 : ℚ) / 1152921504606846976⟩, ⟨(-212881576899 : ℚ) / 1152921504606846976, (106440788459 : ℚ) / 576460752303423488⟩, ⟨(-448543749 : ℚ) / 4503599627370496, (28706799933 : ℚ) / 288230376151711744⟩], ![⟨(-752737084641 : ℚ) / 288230376151711744, (3010948336517 : ℚ) / 1152921504606846976⟩, ⟨(-412217589431 : ℚ) / 288230376151711744, (1648870357755 : ℚ) / 1152921504606846976⟩, ⟨(-840200617395 : ℚ) / 1152921504606846976, (26256269293 : ℚ) / 36028797018963968⟩]]

def state106 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q3.state106, box106⟩

end ABCFlow.Leg3Tangent.Q3
