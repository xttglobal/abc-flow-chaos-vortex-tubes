/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1State101
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def box101 : Fin 2 → JetChecker.Box := ![![⟨(-259725945831 : ℚ) / 576460752303423488, (519451893965 : ℚ) / 1152921504606846976⟩, ⟨(-59274862621 : ℚ) / 576460752303423488, (14818715655 : ℚ) / 144115188075855872⟩, ⟨(-28599243839 : ℚ) / 576460752303423488, (57198487681 : ℚ) / 1152921504606846976⟩], ![⟨(-4763925432697 : ℚ) / 1152921504606846976, (4763925435079 : ℚ) / 1152921504606846976⟩, ⟨(-948708637371 : ℚ) / 1152921504606846976, (948708637369 : ℚ) / 1152921504606846976⟩, ⟨(-433472813031 : ℚ) / 1152921504606846976, (433472813031 : ℚ) / 1152921504606846976⟩]]

def state101 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q1.state101, box101⟩

end ABCFlow.Leg3Tangent.Q1
