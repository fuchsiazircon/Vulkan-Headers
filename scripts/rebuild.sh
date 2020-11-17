#!/bin/bash
# Copyright 2020 The Fuchsia Authors. All rights reserved.
# Use of this source code is governed by a BSD-style license that can be
# found in the LICENSE file.

set -e

SCRIPTPATH="$( cd "$(dirname "$0")" >/dev/null 2>&1 ; pwd -P )"
HEADERSPATH=$SCRIPTPATH/..
if [[ $# -lt 2 ]]
then
  echo "Usage: rebuild.sh <Vulkan-Docs path> <Vulkan-Hpp path"
  exit 1
fi
VULKANDOCSPATH=$1
VULKANHPPPATH=$2

cd $VULKANDOCSPATH/xml
cp $HEADERSPATH/registry/vk.xml .
make
cp ../gen/include/vulkan/vulkan_core.h $HEADERSPATH/include/vulkan
cp ../gen/include/vulkan/vulkan_fuchsia.h $HEADERSPATH/include/vulkan

cd $VULKANHPPPATH
./VulkanHppGenerator $HEADERSPATH/registry/vk.xml
$HEADERSPATH/../../prebuilt/third_party/clang/linux-x64/bin/clang-format --style file -i vulkan/vulkan.hpp
cp vulkan/vulkan.hpp $HEADERSPATH/include/vulkan
