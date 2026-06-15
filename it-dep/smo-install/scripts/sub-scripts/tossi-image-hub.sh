#!/bin/sh
# SPDX-FileCopyrightText: 2026 TOSSI Foundation
# SPDX-License-Identifier: Apache-2.0
#
# Helm post-renderer: renames any image still pointing at an upstream registry to
# the TOSSI Docker Hub account, keeping the last part of the path and the tag.
# Used only when TOSSI_IMAGE_HUB is set (the tossi flavours).
exec sed -E "s#(image:[[:space:]]*[\"']?)(nexus3\.onap\.org:10001|nexus3\.o-ran-sc\.org:[0-9]+|quay\.io|ghcr\.io|docker\.io)/([^/[:space:]\"']+/)*([^/[:space:]\"':]+):#\1docker.io/${TOSSI_IMAGE_HUB:?}/\4:#"
