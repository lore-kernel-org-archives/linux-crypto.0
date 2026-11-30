Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=119.15.109.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796004192;
	b=top7xegXDkrt8t6Zk1q9vFobW0l9YZB0fIu9wqg7tG9AMHtHZH55tVlfjXGukLdncRIX
	 4UCEeDko71yjFi53EDp36XO344cdgcJJptZERszKu4Q0THl7AEEaLsLzbvIDNJXS0dIGT
	 k4cDmohTBwX6di7WQuGzX01jYG5GuJ8ATnhiMwDSf8Pk8hUQ8j3dOGE6L8XqZZXxqkyo6
	 lp3k0NJEifKMiQxCkbuuCcqFDqnO51p9Fcu1usTOcdOjZ49J04oXFDNNkJuqmaCB/cvZj
	 g6TZ/1A+ad6+9iulpPMlO6vlGslEuItr9aT73Z6gzSJWxCve5lAk6xGhyLP8TGw+S2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796004192;
	h=DMARC-Filter:Received:DKIM-Signature:X-GPT-Reason:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ennzidO7D/7tumCCSdbNVdFXt6DL4uKhQKLKWp5H/Hc=;
	b=5S2BpFGeHx0/HV+wePKWkPWWMwPbjnfhPhsXha8Mmu2LvCVdL6n9XT+UQi7dlsT9fY6K
	 Fyl+FS4/qX3N3ePHMrNeCKhJn1KMeDjwAXmosfISojjFHWwzVwPY8f6gBYhsETX2ws37h
	 3uFbusocu7jvpG0lcO8ufG1qKMpEKnbwhJPmHMJwHMit4jPZ5T7iHuFT5rLLqWOn3rrpt
	 WV8HH/PeDQkThbSFH+0o+6ENIGY3XYhVhpNRCr39l1kxHNYIAdE6VlCMvanxDZH/KAwD0
	 8OfGMYZsf3t3+Hxn9PV7v5pnXzrvNGqR0XKCTjs7wNvUZD1a5ra4cZ9Fm37VGS36Wyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=d-silva.org;
	spf=pass smtp.mailfrom=d-silva.org;
	dkim=pass header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b="rTw7sGC/";
	arc=none smtp.remote-ip=119.15.109.137
Received: from www.nmnhosting.com (watt.d-silva.org [119.15.109.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4351606A31C;
	Mon, 30 Nov 2026 02:03:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4351606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=d-silva.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=d-silva.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=rTw7sGC/
Received: from Hawking.lan (hawking.lan [10.0.1.4])
	by www.nmnhosting.com (Postfix) with ESMTP id 2D89445857;
	Mon, 30 Nov 2026 13:03:02 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=d-silva.org; s=2025a;
	t=1796004182;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ennzidO7D/7tumCCSdbNVdFXt6DL4uKhQKLKWp5H/Hc=;
	b=rTw7sGC/UJ7cMLLTAicYAvnmV90E1g3FDVw6MmVNwZSw6n8tIf28PenEC9YCTj6yEzon3a
	RIwBZo6J3U2r0G/LrrQzA7LUm+7YLmCaXuGk009LRuFj1WAJSIuU1wb7tf2s9Taelzagd3
	4LxCP3fTKdaJDGi3NbANLec8+LbpC+Bqwmb4PB7eUHl7DmIrORj/p2wIrHNpPvuO3nhmc5
	sFDsE+yniWw74Mn/Rru9rMrbYdsl2lxj0CKG0apXNEZ84d5IHn2jKC9sqmGKBwSKLl0ybP
	LLE0lVgGOyFVpUa3BsP/ccSLh9hocCTR/sneWTprmHXdsjFx1qQCZ2phjO+vNw==
X-GPT-Reason: legitimate; the email is a technical software patch
	notification that perfectly aligns with the mailbox (alastair@d-silva.org)
	and the sender identity (alastair@d-silva.org); the subject matter
	regarding "dt-bindings" and "Allwinner Crypto Engine" is consistent
	with open-source kernel development; the link to devicetree.org
	is a standard, reputable domain for this type of technical content;
	and there are no signs of urgency, scare tactics, or marketing content.
From: Alastair D'Silva <alastair@d-silva.org>
To: Herbert Xu <herbert@gondor.apana.org.au>,
	"David S . Miller" <davem@davemloft.net>,
	Olivia Mackall <olivia@selenic.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Cc: Andre Przywara <andre.przywara@arm.com>,
	linux-crypto@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Alastair D'Silva <alastair@d-silva.org>
Subject: [PATCH v2 1/4] dt-bindings: crypto: Add Allwinner A523/A733 Crypto Engine
Date: Mon, 30 Nov 2026 13:02:49 +1100
Message-ID: <20261130020253.3574516-2-alastair@d-silva.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130020253.3574516-1-alastair@d-silva.org>
References: <20261130020253.3574516-1-alastair@d-silva.org>
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Document the Allwinner Crypto Engine v5 on A523 and A733 SoCs.

The A733 block is register-compatible with A523 and adds an optional
low-power/entropy control register. The separate CE_SYS clock and reset
belong to the secure TEE instance and do not apply to this node.

Signed-off-by: Alastair D'Silva <alastair@d-silva.org>
---
 .../crypto/allwinner,sun55i-a523-crypto.yaml  | 68 +++++++++++++++++++
 MAINTAINERS                                   |  6 ++
 2 files changed, 74 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/crypto/allwinner,sun55i-a523-crypto.yaml

diff --git a/Documentation/devicetree/bindings/crypto/allwinner,sun55i-a523-crypto.yaml b/Documentation/devicetree/bindings/crypto/allwinner,sun55i-a523-crypto.yaml
new file mode 100644
index 000000000000..cf422a0e5896
--- /dev/null
+++ b/Documentation/devicetree/bindings/crypto/allwinner,sun55i-a523-crypto.yaml
@@ -0,0 +1,68 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/crypto/allwinner,sun55i-a523-crypto.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Allwinner Crypto Engine v5
+
+maintainers:
+  - Alastair D'Silva <alastair@d-silva.org>
+
+properties:
+  compatible:
+    oneOf:
+      - const: allwinner,sun55i-a523-crypto
+      - items:
+          - const: allwinner,sun60i-a733-crypto
+          - const: allwinner,sun55i-a523-crypto
+
+  reg:
+    maxItems: 1
+
+  interrupts:
+    maxItems: 1
+
+  clocks:
+    items:
+      - description: Bus clock
+      - description: Module clock
+      - description: MBus clock
+      - description: TRNG clock
+
+  clock-names:
+    items:
+      - const: bus
+      - const: mod
+      - const: ram
+      - const: trng
+
+  resets:
+    maxItems: 1
+
+required:
+  - compatible
+  - reg
+  - interrupts
+  - clocks
+  - clock-names
+  - resets
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/clock/allwinner,sun60i-a733-ccu.h>
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+    #include <dt-bindings/reset/allwinner,sun60i-a733-ccu.h>
+
+    crypto@4603000 {
+        compatible = "allwinner,sun60i-a733-crypto",
+                     "allwinner,sun55i-a523-crypto";
+        reg = <0x04603000 0x1000>;
+        interrupts = <GIC_SPI 168 IRQ_TYPE_LEVEL_HIGH>;
+        clocks = <&ccu CLK_BUS_CE>, <&ccu CLK_CE>,
+                 <&ccu CLK_MBUS_CE>, <&hosc>;
+        clock-names = "bus", "mod", "ram", "trng";
+        resets = <&ccu RST_BUS_CE>;
+    };
diff --git a/MAINTAINERS b/MAINTAINERS
index 64f8b6153b87..88848bb2c23d 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -942,6 +942,12 @@ T:	git git://linuxtv.org/media.git
 F:	Documentation/devicetree/bindings/media/allwinner,sun6i-a31-mipi-csi2.yaml
 F:	drivers/media/platform/sunxi/sun6i-mipi-csi2/
 
+ALLWINNER CE V5 TRNG DRIVER
+M:	Alastair D'Silva <alastair@d-silva.org>
+L:	linux-crypto@vger.kernel.org
+S:	Maintained
+F:	Documentation/devicetree/bindings/crypto/allwinner,sun55i-a523-crypto.yaml
+
 ALLWINNER CPUFREQ DRIVER
 M:	Yangtao Li <tiny.windzz@gmail.com>
 L:	linux-pm@vger.kernel.org
-- 
2.53.0

