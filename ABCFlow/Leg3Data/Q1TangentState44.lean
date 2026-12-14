/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1State44
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def box44 : Fin 2 → JetChecker.Box := ![![⟨(-49386059 : ℚ) / 576460752303423488, (49386137 : ℚ) / 576460752303423488⟩, ⟨(-21013425 : ℚ) / 1152921504606846976, (21013425 : ℚ) / 1152921504606846976⟩, ⟨(-117909 : ℚ) / 9007199254740992, (117909 : ℚ) / 9007199254740992⟩], ![⟨(-12911722543 : ℚ) / 1152921504606846976, (12911722699 : ℚ) / 1152921504606846976⟩, ⟨(-1309474387 : ℚ) / 1152921504606846976, (327368599 : ℚ) / 288230376151711744⟩, ⟨(-553413045 : ℚ) / 1152921504606846976, (138353261 : ℚ) / 288230376151711744⟩]]

def state44 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q1.state44, box44⟩

end ABCFlow.Leg3Tangent.Q1
