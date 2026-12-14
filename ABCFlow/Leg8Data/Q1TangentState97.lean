/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1State97
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def box97 : Fin 2 → JetChecker.Box := ![![⟨(-839679706569 : ℚ) / 1152921504606846976, (839679706927 : ℚ) / 1152921504606846976⟩, ⟨(-51268560925 : ℚ) / 576460752303423488, (102537121849 : ℚ) / 1152921504606846976⟩, ⟨(-74477351679 : ℚ) / 1152921504606846976, (74477351681 : ℚ) / 1152921504606846976⟩], ![⟨(-783461700567 : ℚ) / 144115188075855872, (6267693606923 : ℚ) / 1152921504606846976⟩, ⟨(-704150245549 : ℚ) / 1152921504606846976, (352075122767 : ℚ) / 576460752303423488⟩, ⟨(-124838606967 : ℚ) / 288230376151711744, (499354427875 : ℚ) / 1152921504606846976⟩]]

def state97 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q1.state97, box97⟩

end ABCFlow.Leg8Tangent.Q1
