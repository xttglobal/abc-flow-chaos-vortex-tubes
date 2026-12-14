/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2State22
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def box22 : Fin 2 → JetChecker.Box := ![![⟨(-98635 : ℚ) / 144115188075855872, (789081 : ℚ) / 1152921504606846976⟩, ⟨(-319959 : ℚ) / 576460752303423488, (159979 : ℚ) / 288230376151711744⟩, ⟨(-62999 : ℚ) / 576460752303423488, (31499 : ℚ) / 288230376151711744⟩], ![⟨(-110312889 : ℚ) / 576460752303423488, (27578223 : ℚ) / 144115188075855872⟩, ⟨(-179096359 : ℚ) / 1152921504606846976, (89548179 : ℚ) / 576460752303423488⟩, ⟨(-8230371 : ℚ) / 288230376151711744, (8230371 : ℚ) / 288230376151711744⟩]]

def state22 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q2.state22, box22⟩

end ABCFlow.Leg4Tangent.Q2
