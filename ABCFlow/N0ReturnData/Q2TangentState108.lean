/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2State108
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def box108 : Fin 2 → JetChecker.Box := ![![⟨(-352177522935 : ℚ) / 1152921504606846976, (352177521341 : ℚ) / 1152921504606846976⟩, ⟨(-282964002167 : ℚ) / 1152921504606846976, (282964002175 : ℚ) / 1152921504606846976⟩, ⟨(-219623782481 : ℚ) / 1152921504606846976, (219623782479 : ℚ) / 1152921504606846976⟩], ![⟨(-83790225947 : ℚ) / 36028797018963968, (670321807725 : ℚ) / 288230376151711744⟩, ⟨(-470899574333 : ℚ) / 288230376151711744, (941799148665 : ℚ) / 576460752303423488⟩, ⟨(-173010894253 : ℚ) / 144115188075855872, (1384087154021 : ℚ) / 1152921504606846976⟩]]

def state108 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q2.state108, box108⟩

end ABCFlow.N0ReturnTangent.Q2
