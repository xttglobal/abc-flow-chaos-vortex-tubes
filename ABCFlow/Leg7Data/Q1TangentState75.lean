/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1State75
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def box75 : Fin 2 → JetChecker.Box := ![![⟨(-44872766621 : ℚ) / 1152921504606846976, (11218191203 : ℚ) / 288230376151711744⟩, ⟨(-25905776057 : ℚ) / 576460752303423488, (25905776043 : ℚ) / 576460752303423488⟩, ⟨(-5386902377 : ℚ) / 144115188075855872, (10773804753 : ℚ) / 288230376151711744⟩], ![⟨(-199460600213 : ℚ) / 576460752303423488, (398921200613 : ℚ) / 1152921504606846976⟩, ⟨(-398083120141 : ℚ) / 1152921504606846976, (199041560073 : ℚ) / 576460752303423488⟩, ⟨(-329152594749 : ℚ) / 1152921504606846976, (5143009293 : ℚ) / 18014398509481984⟩]]

def state75 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q1.state75, box75⟩

end ABCFlow.Leg7Tangent.Q1
