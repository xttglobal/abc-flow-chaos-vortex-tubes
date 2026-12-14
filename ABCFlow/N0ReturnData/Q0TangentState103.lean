/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0State103
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def box103 : Fin 2 → JetChecker.Box := ![![⟨(-263760267961 : ℚ) / 576460752303423488, (527520535759 : ℚ) / 1152921504606846976⟩, ⟨(-104131450203 : ℚ) / 576460752303423488, (104131450207 : ℚ) / 576460752303423488⟩, ⟨(-22207354327 : ℚ) / 288230376151711744, (88829417303 : ℚ) / 1152921504606846976⟩], ![⟨(-516893154465 : ℚ) / 144115188075855872, (4135145236387 : ℚ) / 1152921504606846976⟩, ⟨(-1409637713859 : ℚ) / 1152921504606846976, (1409637713861 : ℚ) / 1152921504606846976⟩, ⟨(-566937444109 : ℚ) / 1152921504606846976, (566937444113 : ℚ) / 1152921504606846976⟩]]

def state103 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q0.state103, box103⟩

end ABCFlow.N0ReturnTangent.Q0
