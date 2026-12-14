/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0State27
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def box27 : Fin 2 → JetChecker.Box := ![![⟨(-36911 : ℚ) / 18014398509481984, (2362309 : ℚ) / 1152921504606846976⟩, ⟨(-445781 : ℚ) / 288230376151711744, (1783111 : ℚ) / 1152921504606846976⟩, ⟨(-370817 : ℚ) / 1152921504606846976, (2897 : ℚ) / 9007199254740992⟩], ![⟨(-273258115 : ℚ) / 576460752303423488, (546516235 : ℚ) / 1152921504606846976⟩, ⟨(-203034395 : ℚ) / 576460752303423488, (50758599 : ℚ) / 144115188075855872⟩, ⟨(-35359913 : ℚ) / 576460752303423488, (17679957 : ℚ) / 288230376151711744⟩]]

def state27 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q0.state27, box27⟩

end ABCFlow.Leg2Tangent.Q0
