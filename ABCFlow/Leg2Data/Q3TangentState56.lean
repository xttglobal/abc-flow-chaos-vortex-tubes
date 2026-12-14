/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3State56
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def box56 : Fin 2 → JetChecker.Box := ![![⟨(-113381299 : ℚ) / 72057594037927936, (1814100777 : ℚ) / 1152921504606846976⟩, ⟨(-88136001 : ℚ) / 144115188075855872, (705088011 : ℚ) / 1152921504606846976⟩, ⟨(-143423643 : ℚ) / 288230376151711744, (286847285 : ℚ) / 576460752303423488⟩], ![⟨(-48246437139 : ℚ) / 576460752303423488, (24123218319 : ℚ) / 288230376151711744⟩, ⟨(-4213135893 : ℚ) / 576460752303423488, (2106567945 : ℚ) / 288230376151711744⟩, ⟨(-6400610689 : ℚ) / 1152921504606846976, (50004771 : ℚ) / 9007199254740992⟩]]

def state56 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q3.state56, box56⟩

end ABCFlow.Leg2Tangent.Q3
