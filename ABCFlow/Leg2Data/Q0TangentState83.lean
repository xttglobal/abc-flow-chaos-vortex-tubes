/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0State83
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def box83 : Fin 2 → JetChecker.Box := ![![⟨(-17399955695 : ℚ) / 144115188075855872, (139199645235 : ℚ) / 1152921504606846976⟩, ⟨(-56002246965 : ℚ) / 1152921504606846976, (28001123477 : ℚ) / 576460752303423488⟩, ⟨(-57770653295 : ℚ) / 1152921504606846976, (28885326653 : ℚ) / 576460752303423488⟩], ![⟨(-1228463246985 : ℚ) / 1152921504606846976, (614231623603 : ℚ) / 576460752303423488⟩, ⟨(-117312788647 : ℚ) / 288230376151711744, (234625577285 : ℚ) / 576460752303423488⟩, ⟨(-483458161027 : ℚ) / 1152921504606846976, (241729080521 : ℚ) / 576460752303423488⟩]]

def state83 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q0.state83, box83⟩

end ABCFlow.Leg2Tangent.Q0
