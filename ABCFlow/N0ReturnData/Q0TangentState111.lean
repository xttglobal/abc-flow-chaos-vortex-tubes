/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0State111
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def box111 : Fin 2 → JetChecker.Box := ![![⟨(-350024580251 : ℚ) / 1152921504606846976, (350024580187 : ℚ) / 1152921504606846976⟩, ⟨(-405236756257 : ℚ) / 1152921504606846976, (202618378129 : ℚ) / 576460752303423488⟩, ⟨(-357456425641 : ℚ) / 1152921504606846976, (44682053203 : ℚ) / 144115188075855872⟩], ![⟨(-318332099275 : ℚ) / 144115188075855872, (1273328397235 : ℚ) / 576460752303423488⟩, ⟨(-659878930379 : ℚ) / 288230376151711744, (2639515721521 : ℚ) / 1152921504606846976⟩, ⟨(-560447444923 : ℚ) / 288230376151711744, (2241789779707 : ℚ) / 1152921504606846976⟩]]

def state111 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q0.state111, box111⟩

end ABCFlow.N0ReturnTangent.Q0
