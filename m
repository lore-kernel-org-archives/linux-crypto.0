Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797854682;
	b=ApSixSK8rbZRE2rbI4I0LRkvmjVkI+Z5bI9jbpwmSGu7uAaY3KNfr+RSkGAdl6h5jDCm
	 A1fOVlSQyhwLFy5DyvqsHwkiL87l8zxGg4hN6+fPcFQJ7tTC4OjVSL6xwdqfXfnBO4e94
	 RvJ8iGQe8sPHIkezDLrVisPpHnFm/QNlpCKJwUluovpb98G0Zzcg3M6RJ536ulTS2u03r
	 P/ua62cxCVPEP7j4vod2BeYb+z3e0HwlWhfb793n9dNFeoE/YRLbINevNH3oNqxxlXqXv
	 IbgadRzlu5EPG/Yy+Y2bDHPNpaZslJL/bouKBBhRP5+/YbPrKHBJDVjyRtZGw/TwExg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797854682;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=qPpoSFLV1XaZuXzXUEVAGDrhDiZTEVQkAvgqcnQ5ie4=;
	b=TkMSqo+mNrhtoTvQzmlmweTL3BuHk+u6CM1sYrEJSNTeofdYYTG51ArxfdJ2SYDBXHul
	 RlzPkV0Mb8TuO5U+IIi9wLoONsdF44TSn3kEdBlQRLMwRMATZUTB+0j5TE/1i/ZgHn0VT
	 0cGWd0le6t0jzyrBagbl1eBjMLgLng2lIf6hTyLMvLbs7EInT+iYo3uy8tt7ZVfDwMGcV
	 WENvDxkxZ7mPu+0ExwSIeHVkPvjoBD0hqLaM64ZTWtPfgZ1GHgzTx1aT1B+a2JMahCxrA
	 A3brZ/XJAWpDy1MVv6qX04Hf2HpgZ4W0ofhv6Gd+QCCjoMQ3e9XVvfU07/aIwDnXY0g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="l/9VFXrY";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01A74606A337;
	Mon, 21 Dec 2026 12:04:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l/9VFXrY
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797854681;
	b=B0ThLA7+SIayWPpzmYQg2Onbo+ye+bwjC7lGjvZaNodDM3zru+hBVc340H8Sfdx4WyW4
	 /Kq5X1N8hYvHTxOl8EVWORXefZWboaKGXCpdXyECeqe38yRdJFLVTjZMqRVL3L0w9CHLl
	 Vxg8l3UNt6PG7E4zTJdRdHMo471gzs4/+zxozq2kqJ+towDPPlKsoDywbIrQ25JEsTB4j
	 Fd63wAW1ovVwiXB6/B2bqnfAcZx4dfxtOGLxYB1e3lJa6HtLU+HKZq8maP/6a7GF4FDA8
	 XUi1ROI+sJBGtS5ImWdF3y3eIzTYjFUpnJNcNtl11TE5YxTuBnq1CaMW/pGI/JmKM+w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797854681;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=qPpoSFLV1XaZuXzXUEVAGDrhDiZTEVQkAvgqcnQ5ie4=;
	b=oSgprfSxnMyxvUi3/5DOLVN+qJl3KKtzb91gu3SPKt1xBIPL4taDu9Go+uUctIZHKJv/
	 F5XuFus+HXH5VV7z9U/oR6xndY4jZyh5aKehQYE4Tm2jQW9CusMMia4wFipv8OxxjoPuR
	 DCasZFa3/OEypC7RLpgPyrJMA6z8JjaoOl8sTpFrhX1FHKycnsEPYKIon8MhwRdMFB249
	 kMemtRTjrqTgW/XGJljqUbt6DauTlkqmwFUj6Lkjoj58XS4V+sq61bXHGrYS1Ss1miWLo
	 +NCo5JMjWNreqAM6jG1nTYf8fMFUeGW4EIx+EBUxFrEE6GdFuRxvMtTjVj6jU/1nsQw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 266B91F000D9;
	Mon, 21 Dec 2026 12:04:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797854681;
	bh=qPpoSFLV1XaZuXzXUEVAGDrhDiZTEVQkAvgqcnQ5ie4=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=l/9VFXrY0HOxD2wGD1RKjdRsMtAPATSoK5PqcrF7zI+YyObn4g9ZFct8y9/6inNkw
	 0ZbMJj3VcflJaiBitn5j646NXCsrv+QmjymjwgaTj/I6JZATgc5sOvsD3kItpEZTnn
	 WHsx1lqcnnkCssJa0htsRbzrjxWEUCfNvghM0VDpDFTForQHqjpetr68PwtX6ep3wg
	 Ansi1+knD4P8s90i5qRzpWgO694wSFlXNR6N5rYIoEAgY4sdchTBG23KLP7qpIiawg
	 YlfKU1z3ZT7ijhG3WP4HNMfEzKPkyj4E5HqDZo5RmiJNEYZSsXd6UNG7Q29L9h+Aa4
	 vUn7K95oRqiVQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7B36C56212;
	Mon, 21 Dec 2026 12:04:40 +0000 (UTC)
From: Mayank Raut via B4 Relay <devnull+msingh2127.gmail.com@kernel.org>
Date: Mon, 21 Dec 2026 12:04:38 +0000
Subject: [PATCH] dt-bindings: rng: amlogic,meson-rng: Add Amlogic SC2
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
Message-Id: <20261221-sc2-rng-v1-1-e62de520b593@gmail.com>
X-B4-Tracking: v=1; b=H4sIANUVKWsC/yWMSw7CMAwFr1J5jSVi2vK5CmKRGKc1i4DigipVv
 TtJu5ynebOASVYxuDULZPmp6TsVcIcGePRpENRnYaAj9Y7IoTFhTgN2IV5O3HHs+QrF/mSJOm+
 l+2Nn+4aX8FTv1QjeBEP2icc61VBoMck84V53Z1jXPyebx06SAAAA
X-Change-ID: 20261221-sc2-rng-5bf83c5cf6c9
To: Olivia Mackall <olivia@selenic.com>, 
 Herbert Xu <herbert@gondor.apana.org.au>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>
Cc: Kevin Hilman <khilman@baylibre.com>, 
 Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 linux-crypto@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org, 
 linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797854679; l=1881;
 i=msingh2127@gmail.com; s=20261216; h=from:subject:message-id;
 bh=oV90oJNvxBad3POKILgWrYdDrLEgL0mMCedNl3VcRUQ=;
 b=asz1pxPM3H5q80m2qR+jnxZ7/Z1c1z0xIpEG9J98yHIsWEqx11Ymi7qYAJ0G35dWP5/yjDDZl
 fLysQJk+XDdDTLcH3A2aQMbEPNkspzQ/P0+gCE0fW4/4ok9f9pnSIXW
X-Developer-Key: i=msingh2127@gmail.com; a=ed25519;
 pk=ovdfAebwOSneWpC4XMCc7d3WfD6+yQ/WxX4HXjHzoWc=
X-Endpoint-Received: by B4 Relay for msingh2127@gmail.com/20261216 with
 auth_id=1898
X-Original-From: Mayank Raut <msingh2127@gmail.com>
Reply-To: msingh2127@gmail.com
Content-Transfer-Encoding: 7bit

From: Mayank Raut <msingh2127@gmail.com>

The Amlogic SC2 (S905X4) hardware RNG works with the S4 driver's
status polling and data read sequence. Document amlogic,sc2-rng with
amlogic,meson-s4-rng as the fallback to select that implementation.

Signed-off-by: Mayank Raut <msingh2127@gmail.com>
---
The Amlogic SC2 (S905X4) is a sibling of the S4 (S905Y4/S805X2) with the
same peripheral register map for most blocks. Mainline has no SC2
support yet; this is part of a set of small series adding it, ending
with the SC2 SoC and Jio JMSC200A board device trees.

Testing: Built on next-20261217 with the combined SC2 series.
The revised device tree has not yet been booted on the board.
With the earlier SC2 compatible spelling and the same S4 fallback,
a 64-byte read from /dev/hwrng succeeded on a Jio JMSC200A.

Tool use: Claude (Anthropic) and GPT (OpenAI) assisted with porting,
builds, hardware tests and drafting these notes.
---
 Documentation/devicetree/bindings/rng/amlogic,meson-rng.yaml | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/Documentation/devicetree/bindings/rng/amlogic,meson-rng.yaml b/Documentation/devicetree/bindings/rng/amlogic,meson-rng.yaml
index f03b87e1b01c..63634074e78f 100644
--- a/Documentation/devicetree/bindings/rng/amlogic,meson-rng.yaml
+++ b/Documentation/devicetree/bindings/rng/amlogic,meson-rng.yaml
@@ -12,9 +12,13 @@ maintainers:
 
 properties:
   compatible:
-    enum:
-      - amlogic,meson-rng
-      - amlogic,meson-s4-rng
+    oneOf:
+      - enum:
+          - amlogic,meson-rng
+          - amlogic,meson-s4-rng
+      - items:
+          - const: amlogic,sc2-rng
+          - const: amlogic,meson-s4-rng
 
   reg:
     maxItems: 1

---
base-commit: 4ec6bc80cce1534fe02ad10f031a47952b7affa7
change-id: 20261221-sc2-rng-5bf83c5cf6c9

Best regards,
--  
Mayank Raut <msingh2127@gmail.com>


