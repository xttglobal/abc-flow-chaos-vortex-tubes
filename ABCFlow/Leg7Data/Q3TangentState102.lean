/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3State102
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def box102 : Fin 2 → JetChecker.Box := ![![⟨(-463372482119 : ℚ) / 576460752303423488, (463372481619 : ℚ) / 576460752303423488⟩, ⟨(-6809644687 : ℚ) / 36028797018963968, (108954314995 : ℚ) / 576460752303423488⟩, ⟨(-53294563527 : ℚ) / 576460752303423488, (53294563527 : ℚ) / 576460752303423488⟩], ![⟨(-7213100888379 : ℚ) / 1152921504606846976, (7213100891967 : ℚ) / 1152921504606846976⟩, ⟨(-1491066423407 : ℚ) / 1152921504606846976, (745533211695 : ℚ) / 576460752303423488⟩, ⟨(-690180694823 : ℚ) / 1152921504606846976, (690180694835 : ℚ) / 1152921504606846976⟩]]

def state102 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q3.state102, box102⟩

end ABCFlow.Leg7Tangent.Q3
