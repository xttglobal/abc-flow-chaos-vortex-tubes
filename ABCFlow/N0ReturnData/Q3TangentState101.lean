/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3State101
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def box101 : Fin 2 → JetChecker.Box := ![![⟨(-639052892899 : ℚ) / 1152921504606846976, (639052893799 : ℚ) / 1152921504606846976⟩, ⟨(-154196155345 : ℚ) / 1152921504606846976, (19274519419 : ℚ) / 144115188075855872⟩, ⟨(-36427066719 : ℚ) / 576460752303423488, (36427066719 : ℚ) / 576460752303423488⟩], ![⟨(-316576983339 : ℚ) / 72057594037927936, (1266307932647 : ℚ) / 288230376151711744⟩, ⟨(-534440162821 : ℚ) / 576460752303423488, (534440162819 : ℚ) / 576460752303423488⟩, ⟨(-239051528675 : ℚ) / 576460752303423488, (478103057349 : ℚ) / 1152921504606846976⟩]]

def state101 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q3.state101, box101⟩

end ABCFlow.N0ReturnTangent.Q3
