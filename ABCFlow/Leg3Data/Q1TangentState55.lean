/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1State55
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def box55 : Fin 2 → JetChecker.Box := ![![⟨(-9979593 : ℚ) / 9007199254740992, (319347189 : ℚ) / 288230376151711744⟩, ⟨(-54926971 : ℚ) / 144115188075855872, (219707883 : ℚ) / 576460752303423488⟩, ⟨(-357492109 : ℚ) / 1152921504606846976, (178746055 : ℚ) / 576460752303423488⟩], ![⟨(-40958076955 : ℚ) / 576460752303423488, (81916154785 : ℚ) / 1152921504606846976⟩, ⟨(-6022744057 : ℚ) / 1152921504606846976, (6022744061 : ℚ) / 1152921504606846976⟩, ⟨(-2216724925 : ℚ) / 576460752303423488, (4433449847 : ℚ) / 1152921504606846976⟩]]

def state55 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q1.state55, box55⟩

end ABCFlow.Leg3Tangent.Q1
