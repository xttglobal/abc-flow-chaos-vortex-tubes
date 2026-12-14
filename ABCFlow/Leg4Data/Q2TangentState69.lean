/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2State69
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def box69 : Fin 2 → JetChecker.Box := ![![⟨(-1713925611 : ℚ) / 144115188075855872, (13711404979 : ℚ) / 1152921504606846976⟩, ⟨(-8625811479 : ℚ) / 576460752303423488, (4312905739 : ℚ) / 288230376151711744⟩, ⟨(-8052267789 : ℚ) / 576460752303423488, (8052267789 : ℚ) / 576460752303423488⟩], ![⟨(-215805333773 : ℚ) / 1152921504606846976, (215805334005 : ℚ) / 1152921504606846976⟩, ⟨(-143833259133 : ℚ) / 1152921504606846976, (71916629567 : ℚ) / 576460752303423488⟩, ⟨(-133484669177 : ℚ) / 1152921504606846976, (16685583647 : ℚ) / 144115188075855872⟩]]

def state69 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q2.state69, box69⟩

end ABCFlow.Leg4Tangent.Q2
