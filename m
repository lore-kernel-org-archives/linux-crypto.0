Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796843941;
	b=AuOCMySue7gIBo6lclYXiv9dYhQITNIhiM5NFQXdJRQpjPWCYTUEk6crsgvmHtIrqLpU
	 4C7BqU2XLWyLQp+Icm7BkRFmKHySr37ATtSZG0PFFTlgaJWWdJ+AYYxRtZhI4uLcguXZt
	 +V1hzQTz6a8HOb9kVieQAq5OuOQp45nTrhWrVLIN88qn/p2NewFStw0iMBsR/Hfu3qfGK
	 70Z5uNCMALFWsgTxttNrqLjP/8CacMaK+p48TySwbBDQIkE1fPUweR52HtYH4tlD42M9q
	 wRUTxtgrDmrjocBfbPZbuQ4zrSYGgrZ2mkFpJ19hn3SHLRX/hhywfiSkXnSGdfuQH3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796843941;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Date:Subject:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=fPdXSsZPu2GJyKGW5Oulsi1SFPtWXt7r0XX9ZALhdss=;
	b=jtptsoHfgjs9jgx6YMX0r50WX3FznCc4FoohMtms7JUB9Mr6wdRnN2VTLWw77npb+uhu
	 xXd3SVvxBmCW27XZHF8vOd2RYdJzyLkq/YM8L88Rgr9npwhdchVn8EpKXlJjJHj8ZIx05
	 FzlCx2JGn8RVVEiWGtyaqmR8Aan1lymiO8WP0MT/wW1uNEfopBIEFKvlbDNa2+r+YF9hS
	 Ohl73W2Sf+ZajAYLHraVYzyKHlvmEvnuCjtoeX44Oz+MeHm7IRhgibKuJAdc6mFy0vgtW
	 g1VDfHgvR0VV+kvX2bx78avNC47/k2Q3LShWnvF0GXNJsqyMdVX/nBxIdYVHSS2O7nA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="HA/NrYcD";
	arc=none smtp.remote-ip=209.85.208.174
Received: from mail-lj1-f174.google.com (mail-lj1-f174.google.com [209.85.208.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0930860A260C
	for <linux-crypto@vger.kernel.org>; Wed,  9 Dec 2026 19:19:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0930860A260C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HA/NrYcD
Received: by mail-lj1-f174.google.com with SMTP id 38308e7fff4ca-3b00804c30aso1764861fa.1
        for <linux-crypto@vger.kernel.org>; Wed, 09 Dec 2026 11:19:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796843939; x=1797448739; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:subject:date:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fPdXSsZPu2GJyKGW5Oulsi1SFPtWXt7r0XX9ZALhdss=;
        b=HA/NrYcDHH2JpMF7rF5UeMj4VxIwU9bJWNvnRB6F4Fqq1TQvXblsGv4cUgYMOjpEuS
         zfL95YwtPl1SZ6XG/WrApBqaDf13pUecDGDLzFO0WwqP8kKxm3xIx4vJJUTBM2zvdb9O
         87D/3lTIpSRgsuKYA/meBN+ttA+aakGlTtRkZioDTdch+6IYKfCTqCYRhQAvPY8vbTVg
         D9Rh50JYs22ukPoqNx2WhMgPlDfb9AWCV2lKODCrvk3dJYxA0IaXzdnC33cfO40MKPrI
         FoPTGbnIVALFCkupE8aHoXYeGxMTBpcpYd7ZjzBLaIv6aiXzM3TLIcEaIm7gnUhuwPWi
         aodw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796843939; x=1797448739;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:subject:date:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fPdXSsZPu2GJyKGW5Oulsi1SFPtWXt7r0XX9ZALhdss=;
        b=YFKqi4GKesqURQ0g3f/n521RxkVfglHfltVejMaWXi7+xYzsqjd2Rd9TnGozs9rcie
         ha9keEoZpFg5hvdwFrig9cfJomXQBPasZUb6hvBi2tu5hvnyVkOqY0WSoyIRGF3LFCWH
         e1EGVF+LSsMl+reytVqlKJxr91hYT4Ba0qXtl+nCjgmKwEoKWpVRpe6KWudSzVZz2Qu+
         RyK3dIRD018m78bDcKxKRstcBA6PUmvxXPSyeqVeOp0FwVoRuoCdzN72Ul6oplECVK24
         5mCX0/km176wvHypjuJcEpvU4r3z/ZUkxFbtnOGy7ecE0JjxrSVsI2drEm2yJ3ezMpD9
         Q6Pg==
X-Forwarded-Encrypted: i=1; AL+hErHcYhm0SRDD1N7cSocsnrznKHcsyws3hrn/FK007ELCS2TzgCsgnTfyu5uWBH9djSdFwqF8ySibOUog+jk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGMd7xnzcyR8CrLly/JSTHxXE0cv46IsChO3mBZEFjVaP/mzftf
	u3Qajh7ACOAyqMztxmTUUADk8pjN1QvtuH6UkujZ73Z8vAiwS5f2XD3B
X-Gm-Gg: AZFdTZflYeOaW5sdHPeyb26mA1QTLI7fSq5GS0juayUyR/cyqwGU//04Vln91puU/SW
	twfEL66c5wDiZoFemLFd+DeV2eA4cNzOuwJtoB0qARoyqnI5e4tAeC6LQF+m6d31q9h0bKS6eKF
	XWq7BHI7FSY904YikZzi35IKyiLy+ZGoQVyg7fQdz4xHdk4g7a7I3IQq7DJlcN0Mw3dYemBUf8c
	JB/FcUtV1KXmGPzIzhrrcL+jh3ZynLN6dQkBY+Weexv0Vf4bXL2PC9ZzpVjG/tQijRXz9xpRVJm
	O4E+xBsSwgIbschquNO4DlH2GlW5mBrFpEVy/p7JPC8/0OA3bIYcRZhiXV9yiU8Ic+PUQ8Zc/A2
	xY4fJKrv4w+H1YHvGMfXbem0rQvp7QEvKLykGYeFjoJ76mq7soUU9K9ywDg2JtUYir2jFY5lYnX
	CRO0zfYUeZZfT2s3FhmCFzNW743t98OGJ+TV+bjn3O1suBaGO9FEAkIHpzSWWJxDT869cCFbcDu
	Kv7plaK1gUBXREXX2iwJL8fG1HPAP/YqU1dOBNjLQxmFX8O9/6fImT+khjyPxYUND3vWAvuB064
	l1kUksyslG9UQWDNiKrh2Lve/xmv+Et8ipNIji8cXbSfil85BQ/nZTg=
X-Received: by 2002:a05:6512:2526:b0:5c3:a5d9:de6b with SMTP id 2adb3069b0e04-5c4218d25f5mr83671e87.10.1796843939132;
        Wed, 09 Dec 2026 11:18:59 -0800 (PST)
Received: from [127.0.1.1] (ip-024-180.users.dtel.ru. [91.210.24.180])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c3b46192f9sm734435e87.65.2026.12.09.11.18.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:18:58 -0800 (PST)
From: Fil Dunsky <filipp.dunsky@gmail.com>
To: Olivia Mackall <olivia@selenic.com>,
 Herbert Xu <herbert@gondor.apana.org.au>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>
Cc: Uwe =?utf-8?q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
 linux-crypto@vger.kernel.org, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Date: Wed, 09 Dec 2026 22:16:11 +0300
Subject: [PATCH v3 1/3] dt-bindings: rng: Add Cortina Systems CS7542 TRNG
Message-ID: <20261209-cs75xx-trng-v3-1-e53888ee6ed0@gmail.com>
In-Reply-To: <20261209-cs75xx-trng-v3-0-e53888ee6ed0@gmail.com>
References: <20261209-cs75xx-trng-v3-0-e53888ee6ed0@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Describe the Elliptic TRNG register block and its reference to the
shared global control syscon.

Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
---
 .../bindings/rng/cortina,cs7542-trng.yaml     | 43 +++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/rng/cortina,cs7542-trng.yaml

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
