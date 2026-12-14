/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2State38
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def box38 : Fin 2 → JetChecker.Box := ![![⟨(-30934353 : ℚ) / 1152921504606846976, (15467131 : ℚ) / 576460752303423488⟩, ⟨(-4989545 : ℚ) / 576460752303423488, (9979071 : ℚ) / 1152921504606846976⟩, ⟨(-73011 : ℚ) / 18014398509481984, (1168175 : ℚ) / 288230376151711744⟩], ![⟨(-1142894175 : ℚ) / 288230376151711744, (4571576735 : ℚ) / 1152921504606846976⟩, ⟨(-1082743323 : ℚ) / 1152921504606846976, (541371663 : ℚ) / 576460752303423488⟩, ⟨(-38478067 : ℚ) / 144115188075855872, (307824535 : ℚ) / 1152921504606846976⟩]]

def state38 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q2.state38, box38⟩

end ABCFlow.N0ReturnTangent.Q2
