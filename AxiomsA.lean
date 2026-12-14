/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlowPaper1Release

/-! Kernel axioms of the declarations that carry Theorem A of the paper.
Theorems B and C live in the separate `ABCFlowPaper41Release` environment;
see `AxiomsBC.lean`. The two release entry points must not be imported together.
Run with `lake env lean AxiomsA.lean` after `lake build`. -/

#print axioms ABCFlow.ActualHorseshoeRelease.cantor_flow_horseshoe
#print axioms ABCFlow.ActualHorseshoeRelease.fullSectionTube_uniformly_hyperbolic
#print axioms ABCFlow.entropy_gt_01313142
#print axioms ABCFlow.ExponentialStreamlines.exists_many_streamlines_with_least_period
#print axioms ABCFlow.ExponentialStreamlines.eventually_least_period_rate_00887226
#print axioms ABCFlow.exists_certified_periodic_drift
#print axioms ABCFlow.PhysicalClassicalEntropy.certified_ergodic_physical_entropy
