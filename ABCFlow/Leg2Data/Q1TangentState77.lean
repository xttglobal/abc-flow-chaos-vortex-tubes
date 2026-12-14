/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1State77
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def box77 : Fin 2 → JetChecker.Box := ![![⟨(-25455872279 : ℚ) / 576460752303423488, (25455872085 : ℚ) / 576460752303423488⟩, ⟨(-32613115073 : ℚ) / 1152921504606846976, (4076639383 : ℚ) / 144115188075855872⟩, ⟨(-21201253669 : ℚ) / 576460752303423488, (42402507343 : ℚ) / 1152921504606846976⟩], ![⟨(-466456614431 : ℚ) / 1152921504606846976, (116614153539 : ℚ) / 288230376151711744⟩, ⟨(-274842068153 : ℚ) / 1152921504606846976, (274842068145 : ℚ) / 1152921504606846976⟩, ⟨(-88927254737 : ℚ) / 288230376151711744, (177854509477 : ℚ) / 576460752303423488⟩]]

def state77 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q1.state77, box77⟩

end ABCFlow.Leg2Tangent.Q1
