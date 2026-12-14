/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2State13
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def box13 : Fin 2 → JetChecker.Box := ![![⟨(-237001 : ℚ) / 1152921504606846976, (29625 : ℚ) / 144115188075855872⟩, ⟨(-42129 : ℚ) / 288230376151711744, (21065 : ℚ) / 144115188075855872⟩, ⟨(-99455 : ℚ) / 1152921504606846976, (99457 : ℚ) / 1152921504606846976⟩], ![⟨(-7477139 : ℚ) / 144115188075855872, (59817113 : ℚ) / 1152921504606846976⟩, ⟨(-42665669 : ℚ) / 1152921504606846976, (10666417 : ℚ) / 288230376151711744⟩, ⟨(-6312429 : ℚ) / 288230376151711744, (12624859 : ℚ) / 576460752303423488⟩]]

def state13 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q2.state13, box13⟩

end ABCFlow.Leg2Tangent.Q2
