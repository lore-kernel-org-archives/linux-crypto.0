Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796164385;
	b=JtunCMdiStjxDBR8cjHGgF3kesj5MiCYp322LB37L/SN+oyjEt9dfk6Gd0YoXLGj8WDB
	 sMIs+toZmeEoUJ4vLFZBRMs0vofpwVDX950hl4lue1l1kUKW+aSuMtasoWtIh57XDJER4
	 IBn8U7+opElBKoj/BOHXKzuOVA6Wk1v5HNfw6VdvnPJc0YzEmYXZdTbFo1VQ/0SgOCkxn
	 /gQqAtWTf/WCuzt8tJPyWsac+0u77i4ZI8k9nwJmQlKcAxLwOSTbnMyzIiQ31b9iCLPL1
	 Tr+i1fLFHPShk7K0NPXoJ7SZj9zX9zIta5GLxb2I1VXcRPN7msWNlHe+RfMY3rJHrBw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796164385;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=qK+Ek9AkOSYvJ6aZwpqXO1SfrR+8IC10f7yTJkf7Xs0=;
	b=opAstEYUSuf/b/08R1yb8qxWgALkLZ0q0cz5HYHaQR2graFWNLOVlvJ2dWW7+FFqnIP4
	 3iDErilRmK9/HLNOr+21MjcBbRuiTLT4SluNk2DBcW9h9jBVsP3lUUUqniJxIryqQWLb3
	 XO2og31aB61QSNCX145RLQApATyM59xG1Z3ang7oxtsoNYDQneW8g0UQOw1hULPNcNhi7
	 2eJK48QRBVtu5oaFcztIbOn/332GZZe/8P5tQR1P7BsyrzbS3DaPCweFYu//r0UKocbnP
	 2YoBHVwEn8PMVlWV8kfwSh+DmpXRGzjzcCO2w2HlYHkNwCCHiHxE8W1EnZgFfI7D6FA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="ad0/uJlj";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31C88606A31A;
	Tue,  1 Dec 2026 22:33:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ad0/uJlj
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796164385;
	b=gcFFVnFcsEInOnAZJUdosi2RPFF5hvs/Ns5WFY1U0gsODWgrFFxw1qVjQx7C7hDVApHm
	 udUuQul8TtxbuIw+16h+QYkoywagDVcsVKmVrMKoeLYtPbpk13glxIKvmvCQon2fSr0Zv
	 gGqvI9QAaJPH8u8vnHxGhL/CDC36ycrip0L/VY1m5ZEiRr7OYUz/BnBkmDHA3hFanaFOj
	 fO/ZWcimT6UBH4xxbsnOXhTTM4Lbf8oyp9J5FbHOYpnzXik1wsaw/yOzO/OfOFOEnqcOS
	 m1KGX6NntV1ck8QxpgIDWcLZUxmawBfgJSHZkqmWazXd4EYJp9w4AImZJrH4F2wZknQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796164385;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=qK+Ek9AkOSYvJ6aZwpqXO1SfrR+8IC10f7yTJkf7Xs0=;
	b=wBRKugTGqD9OD1Rte3aC9fK5NYps69ZjTP9pgl+BEtZCzfZZ8vNmMJxYxilrulkmwUn1
	 D/r5LoyxwX7jXHD3kBXidB5p2TmhEeC86QK1FtfTIlvgpItwiUMt/auqKFR2xBRYwN6uz
	 xAlyHr3GoeyN+KGd6iCRBNLUbE22SQuQuqmdpfDZIxxiHZ16jSv2eSalGxGt/+h6kNqXz
	 Y8vceTLLMJv/nqP7ByyVxYzQA9pyw+hx7DfR52mxrcIyX5+wlN17m28RRHSvSDJGf6mGV
	 ZIG2wJ/m3JR+yotXBgf2GK0FIQGKOW/klABqvid/pE3l6/W5FgLdRhlPR7jPbdZdrcg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 167971F00897;
	Tue,  1 Dec 2026 22:33:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796164385;
	bh=qK+Ek9AkOSYvJ6aZwpqXO1SfrR+8IC10f7yTJkf7Xs0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ad0/uJljdjxmVMFqEnIYI6PZqexYNIk9Hj80Fccx2ISUYvT40sDAw5Lvx/jgdoKJY
	 /C5lbqFRsYuaB3FiooOrvlaOpKLUucom6nq29ISZd0MvJdLn9dmaaAlkqwqQzq4w5f
	 bYQX7OImYsi1LswLhDn5L/WeCaVS/9rwqof1CKm3sgnks4/ciFKvbJAi3lwmPXZF2C
	 w6jCOyKBehT9EYhdmhlVn+tAVDbOFKxxwUnqlafL4i2NXw1qg+Be9gXtQwVXLA7t2i
	 aO0lsyJx/VnzUFT3lqLS0GCWmuk4oB2BA8KsxRWbizUHfGvxe4q+MCANkv0bQOIOCR
	 6P//MRv5mRGEQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 95BEB4F11A;
	Tue,  1 Dec 2026 22:33:03 +0000 (UTC)
From: Alex Ousherovitch via B4 Relay <devnull+aousherovitch.rambus.com@kernel.org>
Date: Tue, 01 Dec 2026 14:32:47 -0800
Subject: [PATCH v10 1/5] dt-bindings: crypto: add Rambus CryptoManager Hub
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261201-cmh-b4-a-v10-v10-1-400aeae79195@rambus.com>
References: <20261201-cmh-b4-a-v10-v10-0-400aeae79195@rambus.com>
In-Reply-To: <20261201-cmh-b4-a-v10-v10-0-400aeae79195@rambus.com>
To: Saravanakrishnan Krishnamoorthy <skrishnamoorthy@rambus.com>, 
 Joel Wittenauer <Joel.Wittenauer@cryptography.com>, 
 Thi Nguyen <thin@rambus.com>, Herbert Xu <herbert@gondor.apana.org.au>, 
 "David S. Miller" <davem@davemloft.net>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: linux-crypto@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org, 
 Alex Ousherovitch <aousherovitch@rambus.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796164382; l=7443;
 i=aousherovitch@rambus.com; s=20261026; h=from:subject:message-id;
 bh=7iiMQPyRWynqu4obzn8t+asKj9IqfTP68DrOqnS4y5U=;
 b=dtse7Rfm2e2iEq1PhrJX+jJ9Eeihk8iz/2+31oAwsitG5+EyNeBoIGoCvW2MzlXJKUEknbVfH
 lTjk/gEH2CdC9/pyyasF2eg/wsVg+XEGXC4WY4Pi51PeN2LuNYkO26o
X-Developer-Key: i=aousherovitch@rambus.com; a=ed25519;
 pk=ECFtTdQUPAolK+qGZ6v7Xm3sRf7rnM7wxpTeFzbqpmA=
X-Endpoint-Received: by B4 Relay for aousherovitch@rambus.com/20261026 with
 auth_id=1330
X-Original-From: Alex Ousherovitch <aousherovitch@rambus.com>
Reply-To: aousherovitch@rambus.com
Content-Transfer-Encoding: 7bit

From: Alex Ousherovitch <aousherovitch@rambus.com>

Add device tree binding schema for the Rambus CryptoManager Hub (CMH)
hardware crypto accelerator.  The binding describes the parent
SoC-level node with its SIC register region and one queue@N child
node per mailbox the host owns, each carrying a reg (mailbox instance
index), an optional interrupt, VCQ ring geometry (rambus,num-slots /
rambus,slot-stride-bytes) and a rambus,cores affinity list.  Which
crypto cores are present is discovered from the SIC CORE_ENABLE
register at probe, not described in the device tree.

Register the 'rambus' vendor prefix for Rambus Inc.

Co-developed-by: Saravanakrishnan Krishnamoorthy <skrishnamoorthy@rambus.com>
Signed-off-by: Saravanakrishnan Krishnamoorthy <skrishnamoorthy@rambus.com>
Signed-off-by: Alex Ousherovitch <aousherovitch@rambus.com>
Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
---
 .../bindings/crypto/rambus,cmh-v1030.yaml          | 145 +++++++++++++++++++++
 .../devicetree/bindings/vendor-prefixes.yaml       |   2 +
 2 files changed, 147 insertions(+)

diff --git a/Documentation/devicetree/bindings/crypto/rambus,cmh-v1030.yaml b/Documentation/devicetree/bindings/crypto/rambus,cmh-v1030.yaml
new file mode 100644
index 000000000000..eef82c2d7179
--- /dev/null
+++ b/Documentation/devicetree/bindings/crypto/rambus,cmh-v1030.yaml
@@ -0,0 +1,145 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/crypto/rambus,cmh-v1030.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Rambus CryptoManager Hub (CMH) Hardware Crypto Accelerator
+
+maintainers:
+  - Alex Ousherovitch <aousherovitch@rambus.com>
+  - Saravanakrishnan Krishnamoorthy <skrishnamoorthy@rambus.com>
+  - Joel Wittenauer <Joel.Wittenauer@cryptography.com>
+
+description: |
+  The Rambus CryptoManager Hub (CMH) is a hardware cryptographic accelerator
+  accessed via a mailbox-based VCQ (Virtual Command Queue) interface.  The
+  host writes VCQ command sequences into per-mailbox DMA queue buffers and
+  rings a doorbell; the CMH eSW processes them and signals completion via
+  interrupt.
+
+  The management host statically partitions the hardware mailboxes across
+  the SoC's host interfaces at integration time; the set of mailboxes a
+  given host owns is therefore fixed and not runtime-discoverable (a
+  mailbox locked to a host reads as unavailable in the SIC availability
+  register).  Each owned mailbox is described by a child node.  Which
+  crypto cores are present is a fixed silicon-build property indicated by
+  the SIC CORE_ENABLE register, so cores are not described in the device
+  tree.  Clock and reset are owned by the management host; a node
+  describing a non-management host has no clock or reset provider of its
+  own, so clocks and reset-gpios are optional.
+
+  CMH gates access to a locked mailbox by a hardware HOST ID presented on
+  the bus with every access, permitting only the owning host's ID.  An
+  integration must present a single, stable HOST ID for all accesses to a
+  given mailbox, independent of the issuing CPU (relevant on SMP hosts
+  whose interconnect encodes the issuing CPU in the HOST ID).
+
+properties:
+  compatible:
+    items:
+      - not: {}
+        description: SoC-specific compatible, e.g. vendor,soc-cmh
+      - const: rambus,cmh-v1030
+
+  reg:
+    maxItems: 1
+    description:
+      SIC (System Interface Controller) MMIO region.  The registers of
+      mailbox instance N are at offset N * 0x1000 within this region.
+
+  clocks:
+    minItems: 1
+    maxItems: 3
+    description:
+      The "core" functional clock, and optionally the half-rate "core-div2"
+      clock (present only on configurations with side-channel-protected
+      cores) and/or the "rt" real-time tick clock.  See clock-names for the
+      valid combinations.
+
+  clock-names:
+    minItems: 1
+    items:
+      - const: core
+      - enum: [core-div2, rt]
+      - const: rt
+
+  reset-gpios:
+    maxItems: 1
+    description:
+      Host-controlled reset for the CryptoManager Hub.  The hub has two
+      external, active-low reset inputs -- a power-on reset and a hard
+      reset; where a board routes one of them to a host GPIO, that line is
+      described here.
+
+  "#address-cells":
+    const: 1
+
+  "#size-cells":
+    const: 0
+
+patternProperties:
+  "^queue@[0-9a-f]+$":
+    type: object
+    description:
+      One node per hardware mailbox (VCQ command queue) this host owns.
+      The set of owned mailboxes is fixed by the management host at
+      integration time and enumerated here.
+    properties:
+      reg:
+        items:
+          - maximum: 63
+        description:
+          0-based mailbox instance index (0..63).  The instance's
+          registers are at reg * 0x1000 within the SIC region.
+
+      interrupts:
+        maxItems: 1
+        description: Completion/error interrupt for this mailbox.
+
+      rambus,num-slots:
+        $ref: /schemas/types.yaml#/definitions/uint32
+        enum: [2, 4, 8, 16, 32, 64, 128, 256, 512, 1024, 2048, 4096, 8192,
+               16384, 32768]
+        default: 64
+        description:
+          Number of VCQ ring slots for this mailbox's command queue in
+          host DMA memory.  This is a per-board, per-mailbox host-memory
+          ring geometry -- boards built around the same SoC (hence the
+          same compatible) may use different ring sizes, so it is
+          described per mailbox rather than derived from the compatible.
+
+      rambus,slot-stride-bytes:
+        $ref: /schemas/types.yaml#/definitions/uint32
+        enum: [512, 1024]
+        default: 512
+        description:
+          Stride in bytes between consecutive VCQ ring slots for this
+          mailbox's command queue.  Like rambus,num-slots this is a
+          per-board host-memory ring geometry, not derived from the
+          compatible.  A slot must hold a complete command sequence,
+          which needs at least 512 bytes.
+
+      rambus,cores:
+        $ref: /schemas/types.yaml#/definitions/string-array
+        items:
+          enum: [hc, aes, sm4, sm3, hcq, qse, pke, ccp]
+        description: |
+          Core-affinity list: the crypto cores whose work is dispatched to
+          this mailbox.  A core may appear on at most one mailbox.  Work
+          for cores not listed on any mailbox may be dispatched through
+          any mailbox.  Optional (default: none -- the mailbox only
+          serves unlisted cores).
+
+    required:
+      - reg
+
+    additionalProperties: false
+
+required:
+  - compatible
+  - reg
+  - "#address-cells"
+  - "#size-cells"
+
+additionalProperties: false
diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index 5471a06f93f1..66537d8f52e6 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -1411,6 +1411,8 @@ patternProperties:
     description: RaidSonic Technology GmbH
   "^ralink,.*":
     description: Mediatek/Ralink Technology Corp.
+  "^rambus,.*":
+    description: Rambus Inc.
   "^ramtron,.*":
     description: Ramtron International
   "^raspberrypi,.*":

-- 
2.43.7


