
.. _program_listing_file_include_sgpl_library_prefab_NopOpLibrary.hpp:

Program Listing for File NopOpLibrary.hpp
=========================================

|exhale_lsh| :ref:`Return to documentation for file <file_include_sgpl_library_prefab_NopOpLibrary.hpp>` (``include/sgpl/library/prefab/NopOpLibrary.hpp``)

.. |exhale_lsh| unicode:: U+021B0 .. UPWARDS ARROW WITH TIP LEFTWARDS

.. code-block:: cpp

   #pragma once
   #ifndef SGPL_LIBRARY_PREFAB_NOPOPLIBRARY_HPP_INCLUDE
   #define SGPL_LIBRARY_PREFAB_NOPOPLIBRARY_HPP_INCLUDE
   
   #include "../../operations/operations.hpp"
   
   #include "../OpLibrary.hpp"
   
   namespace sgpl {
   
   using NopOpLibrary = sgpl::OpLibrary<
     sgpl::Nop<>
   >;
   
   } // namespace sgpl
   
   #endif // #ifndef SGPL_LIBRARY_PREFAB_NOPOPLIBRARY_HPP_INCLUDE
