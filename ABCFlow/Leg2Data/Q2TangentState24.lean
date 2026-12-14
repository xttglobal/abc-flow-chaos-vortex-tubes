/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2State24
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def box24 : Fin 2 → JetChecker.Box := ![![⟨(-20355 : ℚ) / 18014398509481984, (1302729 : ℚ) / 1152921504606846976⟩, ⟨(-521683 : ℚ) / 576460752303423488, (521687 : ℚ) / 576460752303423488⟩, ⟨(-198655 : ℚ) / 1152921504606846976, (97 : ℚ) / 562949953421312⟩], ![⟨(-157387871 : ℚ) / 576460752303423488, (4918371 : ℚ) / 18014398509481984⟩, ⟨(-62947245 : ℚ) / 288230376151711744, (251788977 : ℚ) / 1152921504606846976⟩, ⟨(-43718723 : ℚ) / 1152921504606846976, (43718723 : ℚ) / 1152921504606846976⟩]]

def state24 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q2.state24, box24⟩

end ABCFlow.Leg2Tangent.Q2
