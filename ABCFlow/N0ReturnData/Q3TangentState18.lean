/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3State18
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def box18 : Fin 2 → JetChecker.Box := ![![⟨(-129341 : ℚ) / 288230376151711744, (258677 : ℚ) / 576460752303423488⟩, ⟨(-405251 : ℚ) / 1152921504606846976, (405257 : ℚ) / 1152921504606846976⟩, ⟨(-108177 : ℚ) / 1152921504606846976, (108177 : ℚ) / 1152921504606846976⟩], ![⟨(-60332159 : ℚ) / 576460752303423488, (30166079 : ℚ) / 288230376151711744⟩, ⟨(-47282791 : ℚ) / 576460752303423488, (11820697 : ℚ) / 144115188075855872⟩, ⟨(-24794867 : ℚ) / 1152921504606846976, (12397433 : ℚ) / 576460752303423488⟩]]

def state18 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q3.state18, box18⟩

end ABCFlow.N0ReturnTangent.Q3
