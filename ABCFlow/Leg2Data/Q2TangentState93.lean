/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2State93
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def box93 : Fin 2 → JetChecker.Box := ![![⟨(-129871556585 : ℚ) / 288230376151711744, (519486229323 : ℚ) / 1152921504606846976⟩, ⟨(-69946953767 : ℚ) / 1152921504606846976, (34973476877 : ℚ) / 576460752303423488⟩, ⟨(-44624853115 : ℚ) / 1152921504606846976, (44624853121 : ℚ) / 1152921504606846976⟩], ![⟨(-4544306503761 : ℚ) / 1152921504606846976, (4544306503599 : ℚ) / 1152921504606846976⟩, ⟨(-580977960999 : ℚ) / 1152921504606846976, (36311122563 : ℚ) / 72057594037927936⟩, ⟨(-367655723295 : ℚ) / 1152921504606846976, (183827861645 : ℚ) / 576460752303423488⟩]]

def state93 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q2.state93, box93⟩

end ABCFlow.Leg2Tangent.Q2
