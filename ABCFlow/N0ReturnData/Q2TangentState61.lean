/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2State61
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def box61 : Fin 2 → JetChecker.Box := ![![⟨(-6648475931 : ℚ) / 1152921504606846976, (3324236803 : ℚ) / 576460752303423488⟩, ⟨(-1772621203 : ℚ) / 576460752303423488, (3545242399 : ℚ) / 1152921504606846976⟩, ⟨(-2087149571 : ℚ) / 576460752303423488, (2087149571 : ℚ) / 576460752303423488⟩], ![⟨(-181048834835 : ℚ) / 1152921504606846976, (181048835681 : ℚ) / 1152921504606846976⟩, ⟨(-4011121917 : ℚ) / 144115188075855872, (16044487669 : ℚ) / 576460752303423488⟩, ⟨(-37123570641 : ℚ) / 1152921504606846976, (37123570643 : ℚ) / 1152921504606846976⟩]]

def state61 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q2.state61, box61⟩

end ABCFlow.N0ReturnTangent.Q2
