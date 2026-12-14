/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2State35
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def box35 : Fin 2 → JetChecker.Box := ![![⟨(-6266387 : ℚ) / 576460752303423488, (12532777 : ℚ) / 1152921504606846976⟩, ⟨(-670693 : ℚ) / 144115188075855872, (5365539 : ℚ) / 1152921504606846976⟩, ⟨(-244805 : ℚ) / 144115188075855872, (979219 : ℚ) / 576460752303423488⟩], ![⟨(-1289902787 : ℚ) / 576460752303423488, (644951395 : ℚ) / 288230376151711744⟩, ⟨(-28900363 : ℚ) / 36028797018963968, (924811611 : ℚ) / 1152921504606846976⟩, ⟨(-218598799 : ℚ) / 1152921504606846976, (218598797 : ℚ) / 1152921504606846976⟩]]

def state35 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q2.state35, box35⟩

end ABCFlow.Leg4Tangent.Q2
