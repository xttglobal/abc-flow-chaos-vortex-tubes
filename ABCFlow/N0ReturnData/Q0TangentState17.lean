/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0State17
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def box17 : Fin 2 → JetChecker.Box := ![![⟨(-228019 : ℚ) / 576460752303423488, (57005 : ℚ) / 144115188075855872⟩, ⟨(-344613 : ℚ) / 1152921504606846976, (86153 : ℚ) / 288230376151711744⟩, ⟨(-105799 : ℚ) / 1152921504606846976, (105799 : ℚ) / 1152921504606846976⟩], ![⟨(-106727643 : ℚ) / 1152921504606846976, (106727645 : ℚ) / 1152921504606846976⟩, ⟨(-630607 : ℚ) / 9007199254740992, (40358847 : ℚ) / 576460752303423488⟩, ⟨(-24550787 : ℚ) / 1152921504606846976, (6137697 : ℚ) / 288230376151711744⟩]]

def state17 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q0.state17, box17⟩

end ABCFlow.N0ReturnTangent.Q0
