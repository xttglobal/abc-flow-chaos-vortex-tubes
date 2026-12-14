/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State163
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box163 : Fin 2 → JetChecker.Box := ![![⟨(-409765260079 : ℚ) / 144115188075855872, (3278122087695 : ℚ) / 1152921504606846976⟩, ⟨(-713087560221 : ℚ) / 1152921504606846976, (178271890073 : ℚ) / 288230376151711744⟩, ⟨(-315465642869 : ℚ) / 1152921504606846976, (315465642873 : ℚ) / 1152921504606846976⟩], ![⟨(-32682534617501 : ℚ) / 1152921504606846976, (16341267305093 : ℚ) / 576460752303423488⟩, ⟨(-3923851743189 : ℚ) / 1152921504606846976, (3923851743147 : ℚ) / 1152921504606846976⟩, ⟨(-1589208119745 : ℚ) / 1152921504606846976, (794604059871 : ℚ) / 576460752303423488⟩]]

def state163 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state163, box163⟩

end ABCFlow.Leg6Tangent.Q1
