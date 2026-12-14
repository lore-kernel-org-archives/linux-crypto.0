Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797224767;
	b=1b3U954vcJOcryy5NPJpPb+CmFBqNDeu97vwmCaiFgvuyLxiv4o1lcLzvEpmcoupXrUA
	 pnSIgb0gv1WFKqxpPphLbFYVv43ySqKTAs8NcT95UtB9rg7xydxdN/toJDUzZUuncr876
	 5HBvVNzTwWJzbz643VC5hRyLw8NqqUcWXF6p7xh5HLhqHYB+37/14kHGKrPVzGTB+HA/Y
	 JxVz4tgs5lH5e5700xDzeQ0Tth2xESniopJpuYlWtGqC203daMrppOXS6Qs3M9mnTERx3
	 TPfAF1kVVETQmlRCrQLFHvv4I7mUomGWttUEqRzZH5IADnbVW5ogB3YI/sdp4ORuzkw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797224767;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=44zKWZ2H/NWZb7emJDuZUS2emC3Rs6dhUKWgHMI5syU=;
	b=YMRYmaZrop9wCXSCf8q5Bmo5BErTQgDhIxe8xMdBmfTnr/99N6QE9gz/QNpiB2jpIBH7
	 gVbTu8rQJ3ZEcoWBzkGE2LJRGm1/ipy2C4PrxcRQ6XjRvxhF4Sm6ZRsxdokrFoGYtWn8D
	 B11hBaERoAlZeCn05/Mn9+NsTveVB0IhDH7fFK81HjM6cE1cLMcoZ3i0QML9wGdxKU4jg
	 z5lZuBuuB2etvxpR/UCGWb4KzfUK6bkcJgPA0k3G8EvOHgllmacqucJIt3hPYQHHDl2KJ
	 Zst3FsfZCf/YpX6EQpODsaOVViNpw3D630c/vMkGOfyT6JfREjvySQzO3i/Af/c7MCg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HHlvdGuz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9F72606A6B0;
	Mon, 14 Dec 2026 05:06:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HHlvdGuz
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797224767;
	b=IUubrf/iszAVkrPwgK/hPeSydXJSfEkH3IXR1rml939820PJS8R8hBdyBk/Q8CUrC6Pb
	 thrvYae0oSXfmSzGlaSPsF4FR5fm2GbrQqIRUTQdtWMBDJpEkvEveVa0YVSmZZ4+a8Rw6
	 Y214MVwkZbkIry5E+Q0zjijRVtpmlXz5sNlIjWqnEb2+RhpubwnQKi0K8/VPDozaZLoSU
	 YswE01nZMwifMWVzzKb6DtypXzaPaV7LSveh2BYNqjUh7DArI+GNiGslWTHKRi4qHhFzd
	 nz0pBjMt0fLFiPKfsJgEmWwnUUX8WBiYCg939KvCIe01C5ufySOiBl7H1kHQ6Xmoxow==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797224767;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=44zKWZ2H/NWZb7emJDuZUS2emC3Rs6dhUKWgHMI5syU=;
	b=ZV4uMPw67XFFglTHlzHWxh4Spp0vWhA2jSrc3tFhp2fTwCtVvH//difqcY+OTsgF5CmT
	 0m1e9sGd/xaG9tLXqwsEQ+nTn3h0AXwbUkJTS/olmiiXKAtlOMq0oJwbu7inPFMD5QiU2
	 4wTv0TsAbc+l/6cl0BUofuGXTRcJgktaljDaB507y0PnJXFWUZSbUPNkYLixBQPd+6S8f
	 yuFUQBguo14KTBY6/Uq0QUPgiTMoYy2NngN/6LDspk06jaavF97LUBwL0QbKj+GVx/RMR
	 icD2DqFDanHKwCsEINSlYXWCD8rkANAo/YtIEBQdOkYuT+0LPPpncr7pLmleHs36f9A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C83861F01D78;
	Mon, 14 Dec 2026 05:06:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797224767;
	bh=44zKWZ2H/NWZb7emJDuZUS2emC3Rs6dhUKWgHMI5syU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=HHlvdGuztgqaWEOHI7ogBTozRXhe3q6O6ClfgPEFWhFjRZsXz/W1u678X2f9lGcZo
	 /zUF4YLJgqtp72kexrMiHSptUsDpXuyekggtU0NcjayWtPNlIZZMH/Pz5g2s6a+eZQ
	 4DKW7WOsa0zRmilDlh/9E4rtynPo3cLAG/YAFbFdTX++wL2cTBYmkBeY0ApqWHRO13
	 FVih65/nBJsqOYTdizJx1Mk9aoepO+e/q/EnxoYEcHwzTT71unO5hc6PX3Gm/XGkUd
	 QyDiXbjx+rm8tbDbViebrNoLvx0R6tCgO5eJsiZt6IZ1POwJ210PeCOdEYjrpImM1i
	 mbT32TSb4GioQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 498CA5395C;
	Mon, 14 Dec 2026 05:06:05 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Date: Mon, 14 Dec 2026 08:06:04 +0300
Subject: [PATCH v4 1/3] dt-bindings: rng: Add Cortina Systems CS7542 TRNG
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
Message-Id: <20261214-b4-cs7542-trng-v4-1-c713bc231b9d@gmail.com>
References: <20261214-b4-cs7542-trng-v4-0-c713bc231b9d@gmail.com>
In-Reply-To: <20261214-b4-cs7542-trng-v4-0-c713bc231b9d@gmail.com>
To: Olivia Mackall <olivia@selenic.com>, 
 Herbert Xu <herbert@gondor.apana.org.au>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>, 
 linux-crypto@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797224764; l=1795;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=0xN7z8FIZnyFvjIAWVkJqPoBg9FHtber33lt1KISln4=;
 b=daXi/ZryNReHY8jZFdF+R6xu/ek93zBqId73QNBht1Aog56IZ1x/obMh+PyiUC+JUAvH5kMF/
 VtP6MlYvRpMCutrFXoXBh8ehMb6yyYi08b9Tl6IED7u9EFuS9hxYaTx
X-Developer-Key: i=filipp.dunsky@gmail.com; a=ed25519;
 pk=JAYP8e2rJ54DHOmhNtXud8rl1igAaAXoOHxtJmVXI1g=
X-Endpoint-Received: by B4 Relay for filipp.dunsky@gmail.com/20260930 with
 auth_id=1085
X-Original-From: Fil Dunsky <filipp.dunsky@gmail.com>
Reply-To: filipp.dunsky@gmail.com
Content-Transfer-Encoding: 7bit

From: Fil Dunsky <filipp.dunsky@gmail.com>

Describe the Elliptic TRNG register block and its reference to the
shared global control syscon.

Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
---
 .../bindings/rng/cortina,cs7542-trng.yaml          | 43 ++++++++++++++++++++++
 1 file changed, 43 insertions(+)

diff --git a/Documentation/devicetree/bindings/rng/cortina,cs7542-trng.yaml b/Documentation/devicetree/bindings/rng/cortina,cs7542-trng.yaml
new file mode 100644
index 000000000000..2a3890650eab
--- /dev/null
+++ b/Documentation/devicetree/bindings/rng/cortina,cs7542-trng.yaml
@@ -0,0 +1,43 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/rng/cortina,cs7542-trng.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Cortina Systems CS7542 true random number generator
+
+description: |
+  The CS7542 A0 revision is affected by reseeding erratum 28891.
+  Hardware entropy reseeding requires the CS7542 A1 revision.
+
+maintainers:
+  - Fil Dunsky <filipp.dunsky@gmail.com>
+
+properties:
+  compatible:
+    const: cortina,cs7542-trng
+
+  reg:
+    maxItems: 1
+
+  cortina,syscon:
+    $ref: /schemas/types.yaml#/definitions/phandle
+    description:
+      Global control syscon containing the SoC identification register at
+      offset 0x00 and the scratch register at offset 0xc0.
+      Bit 5 is set before initializing the random number generator.
+
+required:
+  - compatible
+  - reg
+  - cortina,syscon
+
+additionalProperties: false
+
+examples:
+  - |
+    rng@f0600000 {
+        compatible = "cortina,cs7542-trng";
+        reg = <0xf0600000 0x20>;
+        cortina,syscon = <&global_control>;
+    };

-- 
2.53.0


