/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1State89
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def box89 : Fin 2 → JetChecker.Box := ![![⟨(-185009541897 : ℚ) / 576460752303423488, (722693525 : ℚ) / 2251799813685248⟩, ⟨(-19272406513 : ℚ) / 288230376151711744, (77089626071 : ℚ) / 1152921504606846976⟩, ⟨(-2903618387 : ℚ) / 72057594037927936, (23228947091 : ℚ) / 576460752303423488⟩], ![⟨(-1495032312083 : ℚ) / 576460752303423488, (1495032312765 : ℚ) / 576460752303423488⟩, ⟨(-595676322881 : ℚ) / 1152921504606846976, (148919080717 : ℚ) / 288230376151711744⟩, ⟨(-358264731871 : ℚ) / 1152921504606846976, (358264731883 : ℚ) / 1152921504606846976⟩]]

def state89 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q1.state89, box89⟩

end ABCFlow.N0ReturnTangent.Q1
