-- trureturing-ref: b253d330cf4d798996da941c53ba792e34f46e40
import Target
import D5.S3.StatisticalMechanics.Percolation.DirectProductCyclePathBootstrap

theorem wishpool_solution : wishpool_target_prop := by
  simpa only [wishpool_target_prop,
    BresarCyclePathBootstrap.percolationNumber,
    BresarCyclePathBootstrap.Percolates,
    BresarCyclePathBootstrap.step,
    BresarCyclePathBootstrap.dirProd,
    D5.S3.StatisticalMechanics.Percolation.DirectProductCyclePathBootstrap.claim,
    D5.S3.StatisticalMechanics.Percolation.DirectProductCyclePathBootstrap.percolationNumber,
    D5.S3.StatisticalMechanics.Percolation.DirectProductCyclePathBootstrap.Percolates,
    D5.S3.StatisticalMechanics.Percolation.DirectProductCyclePathBootstrap.step,
    D5.S3.StatisticalMechanics.Percolation.DirectProductCyclePathBootstrap.dirProd] using
    D5.S3.StatisticalMechanics.Percolation.DirectProductCyclePathBootstrap.result
