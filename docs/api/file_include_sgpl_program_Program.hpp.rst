
.. _file_include_sgpl_program_Program.hpp:

File Program.hpp
================

|exhale_lsh| :ref:`Parent directory <dir_include_sgpl_program>` (``include/sgpl/program``)

.. |exhale_lsh| unicode:: U+021B0 .. UPWARDS ARROW WITH TIP LEFTWARDS


.. contents:: Contents
   :local:
   :backlinks: none

Definition (``include/sgpl/program/Program.hpp``)
-------------------------------------------------


.. toctree::
   :maxdepth: 1

   program_listing_file_include_sgpl_program_Program.hpp.rst





Includes
--------


- ``../../../third-party/cereal/include/cereal/archives/binary.hpp``

- ``../../../third-party/cereal/include/cereal/archives/json.hpp``

- ``../../../third-party/cereal/include/cereal/types/vector.hpp``

- ``../../../third-party/conduit/include/uit_emp/datastructs/hash_utils.hpp``

- ``../../../third-party/conduit/include/uit_emp/polyfill/span.hpp``

- ``../../../third-party/conduit/include/uitsl/polyfill/filesystem.hpp``

- ``../algorithm/mutate_bits.hpp``

- ``../debug/sgpl_error.hpp``

- ``../utility/ThreadLocalRandom.hpp``

- ``Instruction.hpp`` (:ref:`file_include_sgpl_program_Instruction.hpp`)

- ``OpCodeRectifier.hpp`` (:ref:`file_include_sgpl_program_OpCodeRectifier.hpp`)

- ``algorithm`` (:ref:`file_include_sgpl_algorithm_advance_core.hpp`)

- ``cstddef``

- ``fstream``

- ``sstream``

- ``string``

- ``vector``



Included By
-----------


- :ref:`file_include_sgpl_algorithm_advance_core.hpp`

- :ref:`file_include_sgpl_algorithm_execute_core_cycles.hpp`

- :ref:`file_include_sgpl_algorithm_execute_cpu_n_cycles.hpp`

- :ref:`file_include_sgpl_algorithm_execute_cpu_n_slices.hpp`

- :ref:`file_include_sgpl_algorithm_module_indel_copy.hpp`

- :ref:`file_include_sgpl_hardware_JumpTable.hpp`

- :ref:`file_include_sgpl_introspection_count_cores_with_module_idx.hpp`

- :ref:`file_include_sgpl_introspection_count_instructions.hpp`

- :ref:`file_include_sgpl_introspection_count_modules.hpp`

- :ref:`file_include_sgpl_introspection_count_nop_instructions.hpp`

- :ref:`file_include_sgpl_introspection_count_op_instructions.hpp`

- :ref:`file_include_sgpl_introspection_enumerate_module_ids.hpp`

- :ref:`file_include_sgpl_introspection_get_cur_module_idx.hpp`

- :ref:`file_include_sgpl_introspection_get_module_length.hpp`

- :ref:`file_include_sgpl_introspection_get_module_pos.hpp`

- :ref:`file_include_sgpl_introspection_get_module_regulator.hpp`

- :ref:`file_include_sgpl_introspection_get_module_tag.hpp`

- :ref:`file_include_sgpl_introspection_make_module_mask.hpp`

- :ref:`file_include_sgpl_introspection_summarize_module_expression.hpp`

- :ref:`file_include_sgpl_introspection_summarize_module_regulation.hpp`

- :ref:`file_include_sgpl_morph_nop_out_instruction_category.hpp`

- :ref:`file_include_sgpl_morph_nop_out_instructions.hpp`

- :ref:`file_include_sgpl_morph_nop_out_module.hpp`

- :ref:`file_include_sgpl_morph_nop_out_modules.hpp`

- :ref:`file_include_sgpl_morph_nop_out_nth_op.hpp`

- :ref:`file_include_sgpl_mutate_mutate_copy.hpp`

- :ref:`file_include_sgpl_mutate_point_mutate.hpp`

- :ref:`file_include_sgpl_mutate_sequence_mutate_copy.hpp`

- :ref:`file_include_sgpl_mutate_transpose_invert_mutate.hpp`

- :ref:`file_include_sgpl_operations_actions_ForkIf.hpp`

- :ref:`file_include_sgpl_operations_actions_Nop.hpp`

- :ref:`file_include_sgpl_operations_actions_TerminateIf.hpp`

- :ref:`file_include_sgpl_operations_binary_Add.hpp`

- :ref:`file_include_sgpl_operations_binary_Divide.hpp`

- :ref:`file_include_sgpl_operations_binary_Modulo.hpp`

- :ref:`file_include_sgpl_operations_binary_Multiply.hpp`

- :ref:`file_include_sgpl_operations_binary_Subtract.hpp`

- :ref:`file_include_sgpl_operations_bitwise_BitwiseAnd.hpp`

- :ref:`file_include_sgpl_operations_bitwise_BitwiseNot.hpp`

- :ref:`file_include_sgpl_operations_bitwise_BitwiseOr.hpp`

- :ref:`file_include_sgpl_operations_bitwise_BitwiseShift.hpp`

- :ref:`file_include_sgpl_operations_bitwise_BitwiseXor.hpp`

- :ref:`file_include_sgpl_operations_bitwise_CountOnes.hpp`

- :ref:`file_include_sgpl_operations_bitwise_RandomFill.hpp`

- :ref:`file_include_sgpl_operations_comparison_Equal.hpp`

- :ref:`file_include_sgpl_operations_comparison_GreaterThan.hpp`

- :ref:`file_include_sgpl_operations_comparison_LessThan.hpp`

- :ref:`file_include_sgpl_operations_comparison_LogicalAnd.hpp`

- :ref:`file_include_sgpl_operations_comparison_LogicalOr.hpp`

- :ref:`file_include_sgpl_operations_comparison_NotEqual.hpp`

- :ref:`file_include_sgpl_operations_flow_global_Anchor.hpp`

- :ref:`file_include_sgpl_operations_flow_global_JumpIf.hpp`

- :ref:`file_include_sgpl_operations_flow_global_JumpIfNot.hpp`

- :ref:`file_include_sgpl_operations_flow_global_RegulatorAdj.hpp`

- :ref:`file_include_sgpl_operations_flow_global_RegulatorDecay.hpp`

- :ref:`file_include_sgpl_operations_flow_global_RegulatorGet.hpp`

- :ref:`file_include_sgpl_operations_flow_global_RegulatorSet.hpp`

- :ref:`file_include_sgpl_operations_flow_local_Anchor.hpp`

- :ref:`file_include_sgpl_operations_flow_local_JumpIf.hpp`

- :ref:`file_include_sgpl_operations_flow_local_JumpIfNot.hpp`

- :ref:`file_include_sgpl_operations_flow_local_RegulatorAdj.hpp`

- :ref:`file_include_sgpl_operations_flow_local_RegulatorDecay.hpp`

- :ref:`file_include_sgpl_operations_flow_local_RegulatorGet.hpp`

- :ref:`file_include_sgpl_operations_flow_local_RegulatorSet.hpp`

- :ref:`file_include_sgpl_operations_unary_Decrement.hpp`

- :ref:`file_include_sgpl_operations_unary_Increment.hpp`

- :ref:`file_include_sgpl_operations_unary_Negate.hpp`

- :ref:`file_include_sgpl_operations_unary_Not.hpp`

- :ref:`file_include_sgpl_operations_unary_RandomBool.hpp`

- :ref:`file_include_sgpl_operations_unary_RandomDraw.hpp`

- :ref:`file_include_sgpl_operations_unary_Terminal.hpp`

- :ref:`file_include_sgpl_program_load_program.hpp`

- :ref:`file_include_sgpl_utility_count_operation_random_touches.hpp`




Namespaces
----------


- :ref:`namespace_sgpl`

- :ref:`namespace_std`


Classes
-------


- :ref:`exhale_struct_structstd_1_1hash_3_01sgpl_1_1Program_3_01Spec_01_4_01_4`

- :ref:`exhale_class_classsgpl_1_1Program`


Defines
-------


- :ref:`exhale_define_Program_8hpp_1a4c6040a10a0dd59f9728fbb5e5f67cec`

