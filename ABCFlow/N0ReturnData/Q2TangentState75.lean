/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2State75
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def box75 : Fin 2 → JetChecker.Box := ![![⟨(-39602619325 : ℚ) / 1152921504606846976, (4950327321 : ℚ) / 144115188075855872⟩, ⟨(-37120449719 : ℚ) / 1152921504606846976, (37120449709 : ℚ) / 1152921504606846976⟩, ⟨(-36195927639 : ℚ) / 1152921504606846976, (36195927639 : ℚ) / 1152921504606846976⟩], ![⟨(-348644874815 : ℚ) / 1152921504606846976, (174322437547 : ℚ) / 576460752303423488⟩, ⟨(-144858964743 : ℚ) / 576460752303423488, (289717929491 : ℚ) / 1152921504606846976⟩, ⟨(-280915174893 : ℚ) / 1152921504606846976, (140457587449 : ℚ) / 576460752303423488⟩]]

def state75 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q2.state75, box75⟩

end ABCFlow.N0ReturnTangent.Q2
