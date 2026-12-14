/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1State102
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def box102 : Fin 2 → JetChecker.Box := ![![⟨(-914262755633 : ℚ) / 1152921504606846976, (914262747677 : ℚ) / 1152921504606846976⟩, ⟨(-216024719627 : ℚ) / 1152921504606846976, (216024719633 : ℚ) / 1152921504606846976⟩, ⟨(-105249418583 : ℚ) / 1152921504606846976, (26312354645 : ℚ) / 288230376151711744⟩], ![⟨(-887206479281 : ℚ) / 144115188075855872, (7097651835109 : ℚ) / 1152921504606846976⟩, ⟨(-1472960683455 : ℚ) / 1152921504606846976, (736480341725 : ℚ) / 576460752303423488⟩, ⟨(-678825213157 : ℚ) / 1152921504606846976, (678825213159 : ℚ) / 1152921504606846976⟩]]

def state102 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q1.state102, box102⟩

end ABCFlow.Leg7Tangent.Q1
