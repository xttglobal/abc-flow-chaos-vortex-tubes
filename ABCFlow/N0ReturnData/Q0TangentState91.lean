/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0State91
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def box91 : Fin 2 → JetChecker.Box := ![![⟨(-471330104881 : ℚ) / 1152921504606846976, (471330104717 : ℚ) / 1152921504606846976⟩, ⟨(-38926655127 : ℚ) / 576460752303423488, (38926655129 : ℚ) / 576460752303423488⟩, ⟨(-45537952029 : ℚ) / 1152921504606846976, (45537952023 : ℚ) / 1152921504606846976⟩], ![⟨(-1899598022217 : ℚ) / 576460752303423488, (3799196045103 : ℚ) / 1152921504606846976⟩, ⟨(-299588564743 : ℚ) / 576460752303423488, (599177129485 : ℚ) / 1152921504606846976⟩, ⟨(-348969723697 : ℚ) / 1152921504606846976, (174484861849 : ℚ) / 576460752303423488⟩]]

def state91 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q0.state91, box91⟩

end ABCFlow.N0ReturnTangent.Q0
