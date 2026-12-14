/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1State20
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def box20 : Fin 2 → JetChecker.Box := ![![⟨(-150171 : ℚ) / 288230376151711744, (300349 : ℚ) / 576460752303423488⟩, ⟨(-487193 : ℚ) / 1152921504606846976, (60899 : ℚ) / 144115188075855872⟩, ⟨(-53201 : ℚ) / 576460752303423488, (53201 : ℚ) / 576460752303423488⟩], ![⟨(-5007013 : ℚ) / 36028797018963968, (40056105 : ℚ) / 288230376151711744⟩, ⟨(-65019653 : ℚ) / 576460752303423488, (130039311 : ℚ) / 1152921504606846976⟩, ⟨(-27241159 : ℚ) / 1152921504606846976, (27241159 : ℚ) / 1152921504606846976⟩]]

def state20 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q1.state20, box20⟩

end ABCFlow.Leg3Tangent.Q1
