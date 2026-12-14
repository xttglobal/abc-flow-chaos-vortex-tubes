/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0State114
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def box114 : Fin 2 → JetChecker.Box := ![![⟨(-35449741049 : ℚ) / 72057594037927936, (567195856737 : ℚ) / 1152921504606846976⟩, ⟨(-80854129253 : ℚ) / 144115188075855872, (646833034013 : ℚ) / 1152921504606846976⟩, ⟨(-204379672115 : ℚ) / 576460752303423488, (408759344211 : ℚ) / 1152921504606846976⟩], ![⟨(-969334637147 : ℚ) / 288230376151711744, (3877338548801 : ℚ) / 1152921504606846976⟩, ⟨(-4146546374775 : ℚ) / 1152921504606846976, (2073273187395 : ℚ) / 576460752303423488⟩, ⟨(-2561684025679 : ℚ) / 1152921504606846976, (2561684025697 : ℚ) / 1152921504606846976⟩]]

def state114 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q0.state114, box114⟩

end ABCFlow.N0ReturnTangent.Q0
