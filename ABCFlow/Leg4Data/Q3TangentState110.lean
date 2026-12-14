/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3State110
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def box110 : Fin 2 → JetChecker.Box := ![![⟨(-95374272317 : ℚ) / 288230376151711744, (381497086857 : ℚ) / 1152921504606846976⟩, ⟨(-75992397603 : ℚ) / 288230376151711744, (303969590419 : ℚ) / 1152921504606846976⟩, ⟨(-120750832391 : ℚ) / 576460752303423488, (241501664781 : ℚ) / 1152921504606846976⟩], ![⟨(-1535255028951 : ℚ) / 576460752303423488, (3070510059449 : ℚ) / 1152921504606846976⟩, ⟨(-1060314059113 : ℚ) / 576460752303423488, (2120628118235 : ℚ) / 1152921504606846976⟩, ⟨(-24920484997 : ℚ) / 18014398509481984, (398727759951 : ℚ) / 288230376151711744⟩]]

def state110 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q3.state110, box110⟩

end ABCFlow.Leg4Tangent.Q3
