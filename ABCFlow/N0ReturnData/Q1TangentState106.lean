/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1State106
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def box106 : Fin 2 → JetChecker.Box := ![![⟨(-401984013133 : ℚ) / 1152921504606846976, (6281000219 : ℚ) / 18014398509481984⟩, ⟨(-264980931697 : ℚ) / 1152921504606846976, (264980931723 : ℚ) / 1152921504606846976⟩, ⟨(-36921518417 : ℚ) / 288230376151711744, (147686073657 : ℚ) / 1152921504606846976⟩], ![⟨(-194160638533 : ℚ) / 72057594037927936, (3106570217729 : ℚ) / 1152921504606846976⟩, ⟨(-884746150625 : ℚ) / 576460752303423488, (884746150615 : ℚ) / 576460752303423488⟩, ⟨(-931774980043 : ℚ) / 1152921504606846976, (465887490027 : ℚ) / 576460752303423488⟩]]

def state106 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q1.state106, box106⟩

end ABCFlow.N0ReturnTangent.Q1
