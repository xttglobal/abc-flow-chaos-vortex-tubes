/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2State41
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def box41 : Fin 2 → JetChecker.Box := ![![⟨(-51653173 : ℚ) / 1152921504606846976, (25826517 : ℚ) / 576460752303423488⟩, ⟨(-13077561 : ℚ) / 1152921504606846976, (3269385 : ℚ) / 288230376151711744⟩, ⟨(-3840349 : ℚ) / 576460752303423488, (7680699 : ℚ) / 1152921504606846976⟩], ![⟨(-3867959611 : ℚ) / 576460752303423488, (966989905 : ℚ) / 144115188075855872⟩, ⟨(-298625301 : ℚ) / 288230376151711744, (1194501197 : ℚ) / 1152921504606846976⟩, ⟨(-409838693 : ℚ) / 1152921504606846976, (204919347 : ℚ) / 576460752303423488⟩]]

def state41 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q2.state41, box41⟩

end ABCFlow.Leg3Tangent.Q2
