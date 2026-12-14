/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1State111
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def box111 : Fin 2 → JetChecker.Box := ![![⟨(-309556439753 : ℚ) / 1152921504606846976, (309556439125 : ℚ) / 1152921504606846976⟩, ⟨(-177964376129 : ℚ) / 576460752303423488, (355928752251 : ℚ) / 1152921504606846976⟩, ⟨(-156978334805 : ℚ) / 576460752303423488, (313956669629 : ℚ) / 1152921504606846976⟩], ![⟨(-611756031419 : ℚ) / 288230376151711744, (305878015655 : ℚ) / 144115188075855872⟩, ⟨(-2515996319171 : ℚ) / 1152921504606846976, (1257998159579 : ℚ) / 576460752303423488⟩, ⟨(-1068170074641 : ℚ) / 576460752303423488, (1068170074643 : ℚ) / 576460752303423488⟩]]

def state111 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q1.state111, box111⟩

end ABCFlow.Leg2Tangent.Q1
