/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1State109
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def box109 : Fin 2 → JetChecker.Box := ![![⟨(-63275668847 : ℚ) / 144115188075855872, (506205347171 : ℚ) / 1152921504606846976⟩, ⟨(-409172548699 : ℚ) / 1152921504606846976, (102293137177 : ℚ) / 288230376151711744⟩, ⟨(-152986493365 : ℚ) / 576460752303423488, (152986493359 : ℚ) / 576460752303423488⟩], ![⟨(-3781810263951 : ℚ) / 1152921504606846976, (3781810264339 : ℚ) / 1152921504606846976⟩, ⟨(-335063747103 : ℚ) / 144115188075855872, (167531873551 : ℚ) / 72057594037927936⟩, ⟨(-237004904929 : ℚ) / 144115188075855872, (1896039239441 : ℚ) / 1152921504606846976⟩]]

def state109 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q1.state109, box109⟩

end ABCFlow.Leg7Tangent.Q1
