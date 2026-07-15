[Mesh]

  construct_side_list_from_node_list=true

  [tess]
    type = FileMeshGenerator
    file= 'uniform_recti.msh'
    #file = 'testout.msh'
  []

  [right_boundary]
    type = BoundingBoxNodeSetGenerator
    input = tess
    new_boundary = 560
    bottom_left = '0.9999999 -0.2 0'
    top_right = '1.2 1.2 0'
  []

  [left_boundary]
    type = BoundingBoxNodeSetGenerator
    input = right_boundary
    new_boundary = 561
    bottom_left = '-0.2 -0.2 0'
    top_right = '0.00015 1.2 0'
  []

  [top_boundary]
    type = BoundingBoxNodeSetGenerator
    input = left_boundary
    new_boundary = 562
    bottom_left = '-0.2 0.999999 0'
    top_right = '1.2 1.2 0'
  []

  [bottom_boundary]
    type = BoundingBoxNodeSetGenerator
    input = top_boundary
    new_boundary = 559
    bottom_left = '-0.2 -0.2 0'
    top_right = '1.2 0.00015 0'
  []

  [bottom_right]
    type = BoundingBoxNodeSetGenerator
    input = bottom_boundary
    new_boundary = 564
    bottom_left = '0.999999 -0.2 0'
    top_right = '1.2 0.0000001 0'
  []

  [top_right]
    type = BoundingBoxNodeSetGenerator
    input = bottom_right
    new_boundary = 565
    bottom_left = '-0.2 0.999999 0'
    top_right = '0.000001 1.2 0'
  []

  [breakmesh]
    type = BreakMeshByBlockGenerator
    input = top_right
    split_interface = true
    #interface_name = czm_boundary
  []

[]

[UserObjects]
  [euler_angles]
    type = PropertyReadFile
    nprop = 3
    prop_file_name = 'euler_ang_file.txt'
    read_type = 'block'
    nblock = 100
    use_zero_based_block_indexing = false
  []

[]


##################################################################################
[GlobalParams]
  displacements = 'disp_x disp_y'
[]

[Variables]
  [disp_x]
    order = FIRST
    family = LAGRANGE
  []
  [disp_y]
    order = FIRST
    family = LAGRANGE
  []
  [global_strain]
    order = THIRD
    family = SCALAR
  []
[]

[AuxVariables]
  [temp]
    order = CONSTANT
    family = MONOMIAL
  []
  [irr_def]
    order = CONSTANT
    family = MONOMIAL
  []
  [time]
    order = CONSTANT
    family = MONOMIAL
  []
  [m_ec]
    order = CONSTANT
    family = MONOMIAL
  []
  [m_ea]
    order = CONSTANT
    family = MONOMIAL
  []
  [m_vc]
    order = CONSTANT
    family = MONOMIAL
  []
  [CTE_0]
    order = CONSTANT
    family = MONOMIAL
  []

[]

###################################################################################
[Functions]

  [temp_def]
    type = ConstantFunction
    value = 298
  []
  [irr_def]
    type = ParsedFunction
    expression = '1*t'
  []
  [time_def]
    type = ParsedFunction
    expression = '1*t'
  []
  [m_ec_def]
    type = ConstantFunction
    value = -0.01
  []
  [m_ea_def]
    type = ConstantFunction
    value = 0.05
  []
  [m_vc_def]
    type = ConstantFunction
    value = -0.01
  []
  [CTE_0_def]
    type = ConstantFunction
    value = 1.3e-5 #1.3e-5
  []
[]



###################################################################################
[Physics]

  [SolidMechanics]

    [QuasiStatic]
      [all]
        eigenstrain_names = 'thermal_strain irr_strain'
        add_variables = true
        global_strain = global_strain
        generate_output = 'vonmises_stress'
        #out_of_plane_strain = strain_zz
      []
    []
    
    [CohesiveZone]
      [all]
        boundary = '566 567 568 569 570 571 572 573 574 575 576 577 578 579 580 581 582 583 584 585 586 588 589 590 591 592 593 594 595 596 597 599 600 601 602 603 604 605 606 607 608 609 610 611 612 613 614 615 616 617 618 619 620 621 622 623 624 626 627 628 629 633 634 637 638 639 640 641 642 643 644 645 646 647 648 649 650 651 652 654 655 656 657 658 661 662 663 666 667 668 669 672 673 674 677 678 679 682 683 684 685 688 689 690 691 692 693 694 695 696 697 698 701 702 703 704 705 706 710 711 712 715 716 717 718 719 724 725 730 734 735 736 737 742 743 747 748 757 758 759 760 764 765 766 772 776 777 778 782 783 784 788 789 790 795 796 800 801 802 803 807 808 809 839 846 851 852 891'
        strain = SMALL
      []
    []  

    [GlobalStrain]
      [global_strain]
        scalar_global_strain = global_strain
        displacements = 'disp_x disp_y'
        auxiliary_displacements = 'gs_ux gs_uy'
        global_displacements = 'ug_x ug_y'
        applied_stress_tensor = '0 0 0 0 0 0 0 0 0'
      []
    []
  []
[]

###################################################################################



[AuxKernels]
  [tempfuncaux]
    type = FunctionAux
    variable = temp
    function = temp_def
    use_displaced_mesh = false
  []
  [timefuncaux]
    type = FunctionAux
    variable = time
    function = time_def
    use_displaced_mesh = false
  []
  [cte0funcaux]
    type = FunctionAux
    variable = CTE_0
    function = CTE_0_def
    use_displaced_mesh = false
  []
  [mvcfuncaux]
    type = FunctionAux
    variable = m_vc
    function = m_vc_def
    use_displaced_mesh = false
  []
  [mecfuncaux]
    type = FunctionAux
    variable = m_ec
    function = m_ec_def
    use_displaced_mesh = false
  []
  [meafuncaux]
    type = FunctionAux
    variable = m_ea
    function = m_ea_def
    use_displaced_mesh = false
  []

[]

###################################################################################
[BCs]

  [Periodic]
    [all]
      variable = 'disp_x disp_y'
      auto_direction = 'x y'
    []
  []

  [fixed_point1_dispy]
    type = DirichletBC
    boundary = 564
    variable = disp_y
    value = 0.
  []  

  [fixed_point1_dispx]
    type = DirichletBC
    boundary = 564
    variable = disp_x
    value = 0.
  []  

  [fixed_point2_dispy]
    type = DirichletBC
    boundary = 565
    variable = disp_y
    value = 0.
  []  

[]



###################################################################################
[Materials]

  [therm_prefactor]
    type = ParsedMaterial
    coupled_variables = 'time CTE_0 temp'
    property_name = therm_prefactor
    constant_names = 'm_cte T'
    constant_expressions = '2.6e-5 2300' #'2.65e-5 298'
    expression = 'time*CTE_0*(temp-T)' #'(CTE_0*((1+m_cte)*irr)*(temp-T))'
  []
  [thermal_strain]
    type = ComputeVariableEigenstrain
    eigen_base = '-0.0577 0 0 0 1 0 0 0 1'
    args = 'temp'
    prefactor = therm_prefactor
    eigenstrain_name = thermal_strain
  []
  [irr_prefactor]
    type = DerivativeParsedMaterial
    #block = '100'
    coupled_variables = 'irr_def'
    property_name = irr_prefactor
    constant_names = 'm'
    constant_expressions = '11.85'
    expression = '((m*irr_def))' #/100
  []
  [irr_strain]
    type = ComputeVariableEigenstrain
    eigen_base = '-0.31 0 0 0 1 0 0 0 1'
    args = 'irr_def'
    prefactor = irr_prefactor
    eigenstrain_name = irr_strain
  []
  [elasticity_tensor]
    type = ComputeElasticityTensorCP
    fill_method = orthotropic
    C_ijkl = '1.095e12 3.65e10 1.095e12 2.8568e8 9.549e6 2.8568e8 0.03 0.03 0.9 0.9 0.03 0.03'
    read_prop_user_object = euler_angles
  []
  [czm]
    type = BiLinearMixedModeTraction
    boundary = '566 567 568 569 570 571 572 573 574 575 576 577 578 579 580 581 582 583 584 585 586 588 589 590 591 592 593 594 595 596 597 599 600 601 602 603 604 605 606 607 608 609 610 611 612 613 614 615 616 617 618 619 620 621 622 623 624 626 627 628 629 633 634 637 638 639 640 641 642 643 644 645 646 647 648 649 650 651 652 654 655 656 657 658 661 662 663 666 667 668 669 672 673 674 677 678 679 682 683 684 685 688 689 690 691 692 693 694 695 696 697 698 701 702 703 704 705 706 710 711 712 715 716 717 718 719 724 725 730 734 735 736 737 742 743 747 748 757 758 759 760 764 765 766 772 776 777 778 782 783 784 788 789 790 795 796 800 801 802 803 807 808 809 839 846 851 852 891'
    penalty_stiffness = 1e14
    GI_c = 1e4
    GII_c = 1e5
    eta = 2.2
    normal_strength = 1e4
    shear_strength = 1e4
    displacements = 'disp_x disp_y'
    viscosity = 1e-4
    lag_mode_mixity = true
    lag_displacement_jump = true
  []
  [stress]
    type = ComputeLinearElasticStress
  []
[]
[Preconditioning]
  [prec1]
    type = SMP
    full = true
  []
[]


[Executioner]
  [Predictor]
    type = SimplePredictor 
    scale = 1
  []
  type = Transient
  # [./TimeIntegrator]
  #   # type = ImplicitEuler
  #   # type = BDF2
  #   # type = CrankNicolson
  #   # type = ImplicitMidpoint
  #   # type = LStableDirk2
  #   # type = LStableDirk3
  #   # type = LStableDirk4
  #   # type = AStableDirk4
  #   #
  #   # Explicit methods
  #   # type = ExplicitEuler
  #   # type = ExplicitMidpoint
  #   # type = Heun
  #   # type = Ralston
  # [../]
  solve_type = 'NEWTON'
  nl_max_its = 1000
  #nl_rel_tol = 5e-5
  nl_abs_tol = 6e-5
  line_search = bt
  petsc_options_iname = '-pc_type -pc_factor_mat_solver_type'
  petsc_options_value = 'lu superlu_dist'
  automatic_scaling = true
  dt = 0.1
  end_time = 1
  # fixed_point_max_its = 50
  # fixed_point_rel_tol = 1e-6
[]

[Outputs]
  exodus = true
  csv = true
  print_linear_residuals = true
[]

# [Debug]
#   error_on_residual_nan = true
# []

 





