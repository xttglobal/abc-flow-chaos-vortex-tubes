/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3State79
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def box79 : Fin 2 → JetChecker.Box := ![![⟨(-63751309319 : ℚ) / 1152921504606846976, (63751309611 : ℚ) / 1152921504606846976⟩, ⟨(-15581247917 : ℚ) / 576460752303423488, (973827995 : ℚ) / 36028797018963968⟩, ⟨(-24053895903 : ℚ) / 576460752303423488, (48107791795 : ℚ) / 1152921504606846976⟩], ![⟨(-306702750805 : ℚ) / 576460752303423488, (306702750443 : ℚ) / 576460752303423488⟩, ⟨(-70102477989 : ℚ) / 288230376151711744, (140204955975 : ℚ) / 576460752303423488⟩, ⟨(-53936176619 : ℚ) / 144115188075855872, (107872353233 : ℚ) / 288230376151711744⟩]]

def state79 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q3.state79, box79⟩

end ABCFlow.Leg3Tangent.Q3
