/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3State115
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def box115 : Fin 2 → JetChecker.Box := ![![⟨(-13039150175 : ℚ) / 18014398509481984, (834505611407 : ℚ) / 1152921504606846976⟩, ⟨(-811470310279 : ℚ) / 1152921504606846976, (202867577565 : ℚ) / 288230376151711744⟩, ⟨(-465374905031 : ℚ) / 1152921504606846976, (232687452499 : ℚ) / 576460752303423488⟩], ![⟨(-5262466221001 : ℚ) / 1152921504606846976, (657808277663 : ℚ) / 144115188075855872⟩, ⟨(-4866491455229 : ℚ) / 1152921504606846976, (2433245727625 : ℚ) / 576460752303423488⟩, ⟨(-683800145989 : ℚ) / 288230376151711744, (1367600291989 : ℚ) / 576460752303423488⟩]]

def state115 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q3.state115, box115⟩

end ABCFlow.Leg8Tangent.Q3
