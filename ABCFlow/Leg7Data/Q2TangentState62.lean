/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2State62
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def box62 : Fin 2 → JetChecker.Box := ![![⟨(-4605274697 : ℚ) / 576460752303423488, (1151319091 : ℚ) / 144115188075855872⟩, ⟨(-4954621685 : ℚ) / 1152921504606846976, (19353991 : ℚ) / 4503599627370496⟩, ⟨(-5740215751 : ℚ) / 1152921504606846976, (5740215753 : ℚ) / 1152921504606846976⟩], ![⟨(-118114949381 : ℚ) / 576460752303423488, (118114951109 : ℚ) / 576460752303423488⟩, ⟨(-44472192927 : ℚ) / 1152921504606846976, (44472192935 : ℚ) / 1152921504606846976⟩, ⟨(-50683468415 : ℚ) / 1152921504606846976, (395964597 : ℚ) / 9007199254740992⟩]]

def state62 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q2.state62, box62⟩

end ABCFlow.Leg7Tangent.Q2
