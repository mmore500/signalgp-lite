
.. _program_listing_file_include_sgpl_library_prefab_ArithmeticOpLibrary.hpp:

Program Listing for File ArithmeticOpLibrary.hpp
================================================

|exhale_lsh| :ref:`Return to documentation for file <file_include_sgpl_library_prefab_ArithmeticOpLibrary.hpp>` (``include/sgpl/library/prefab/ArithmeticOpLibrary.hpp``)

.. |exhale_lsh| unicode:: U+021B0 .. UPWARDS ARROW WITH TIP LEFTWARDS

.. code-block:: cpp

   #pragma once
   #ifndef SGPL_LIBRARY_PREFAB_ARITHMETICOPLIBRARY_HPP_INCLUDE
   #define SGPL_LIBRARY_PREFAB_ARITHMETICOPLIBRARY_HPP_INCLUDE
   
   #include "../../operations/operations.hpp"
   
   #include "../OpLibrary.hpp"
   
   namespace sgpl {
   
   using ArithmeticOpLibrary = sgpl::OpLibrary<
     sgpl::Add,
     sgpl::Divide,
     sgpl::Multiply,
     sgpl::Subtract//,
     // sgpl::Modulo,
     // sgpl::Terminal<>
   >;
   
   } // namespace sgpl
   
   #endif // #ifndef SGPL_LIBRARY_PREFAB_ARITHMETICOPLIBRARY_HPP_INCLUDE
