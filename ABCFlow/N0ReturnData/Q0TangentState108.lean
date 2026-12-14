/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0State108
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def box108 : Fin 2 → JetChecker.Box := ![![⟨(-87016066925 : ℚ) / 288230376151711744, (174032133805 : ℚ) / 576460752303423488⟩, ⟨(-280133275119 : ℚ) / 1152921504606846976, (35016659391 : ℚ) / 144115188075855872⟩, ⟨(-108916033509 : ℚ) / 576460752303423488, (217832067007 : ℚ) / 1152921504606846976⟩], ![⟨(-2643265921009 : ℚ) / 1152921504606846976, (1321632960689 : ℚ) / 576460752303423488⟩, ⟨(-1858732920441 : ℚ) / 1152921504606846976, (1858732920443 : ℚ) / 1152921504606846976⟩, ⟨(-1368090207397 : ℚ) / 1152921504606846976, (1368090207407 : ℚ) / 1152921504606846976⟩]]

def state108 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q0.state108, box108⟩

end ABCFlow.N0ReturnTangent.Q0
