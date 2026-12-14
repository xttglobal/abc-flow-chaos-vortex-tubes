/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0State81
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def box81 : Fin 2 → JetChecker.Box := ![![⟨(-56069684735 : ℚ) / 576460752303423488, (112139369419 : ℚ) / 1152921504606846976⟩, ⟨(-24416202473 : ℚ) / 576460752303423488, (48832404947 : ℚ) / 1152921504606846976⟩, ⟨(-128993451 : ℚ) / 2251799813685248, (33022323453 : ℚ) / 576460752303423488⟩], ![⟨(-916640430729 : ℚ) / 1152921504606846976, (114580053867 : ℚ) / 144115188075855872⟩, ⟨(-189163154859 : ℚ) / 576460752303423488, (189163154859 : ℚ) / 576460752303423488⟩, ⟨(-255355197609 : ℚ) / 576460752303423488, (255355197611 : ℚ) / 576460752303423488⟩]]

def state81 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q0.state81, box81⟩

end ABCFlow.N0ReturnTangent.Q0
