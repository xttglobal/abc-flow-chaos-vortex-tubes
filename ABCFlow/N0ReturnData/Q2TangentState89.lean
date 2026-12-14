/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2State89
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def box89 : Fin 2 → JetChecker.Box := ![![⟨(-185772299693 : ℚ) / 576460752303423488, (185772298545 : ℚ) / 576460752303423488⟩, ⟨(-77506064621 : ℚ) / 1152921504606846976, (19376516155 : ℚ) / 288230376151711744⟩, ⟨(-23354357615 : ℚ) / 576460752303423488, (11677178807 : ℚ) / 288230376151711744⟩], ![⟨(-1502807987219 : ℚ) / 576460752303423488, (1502807987649 : ℚ) / 576460752303423488⟩, ⟨(-299828123129 : ℚ) / 576460752303423488, (599656246253 : ℚ) / 1152921504606846976⟩, ⟨(-180330644267 : ℚ) / 576460752303423488, (360661288537 : ℚ) / 1152921504606846976⟩]]

def state89 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q2.state89, box89⟩

end ABCFlow.N0ReturnTangent.Q2
