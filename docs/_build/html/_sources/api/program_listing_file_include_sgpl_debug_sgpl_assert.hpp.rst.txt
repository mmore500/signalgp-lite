
.. _program_listing_file_include_sgpl_debug_sgpl_assert.hpp:

Program Listing for File sgpl_assert.hpp
========================================

|exhale_lsh| :ref:`Return to documentation for file <file_include_sgpl_debug_sgpl_assert.hpp>` (``include/sgpl/debug/sgpl_assert.hpp``)

.. |exhale_lsh| unicode:: U+021B0 .. UPWARDS ARROW WITH TIP LEFTWARDS

.. code-block:: cpp

   #pragma once
   #ifndef SGPL_DEBUG_SGPL_ASSERT_HPP_INCLUDE
   #define SGPL_DEBUG_SGPL_ASSERT_HPP_INCLUDE
   
   #include "sgpl_always_assert.hpp"
   
   #ifndef NDEBUG
   #define sgpl_assert(expr, ...) sgpl_always_assert(expr, __VA_ARGS__)
   #else
   #define sgpl_assert(expr, ...)
   #endif // #ifndef NDEBUG
   
   #endif // #ifndef SGPL_DEBUG_SGPL_ASSERT_HPP_INCLUDE
