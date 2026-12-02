Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796206048;
	b=kiVZ8gXPIN1BcylZY9IPdas0ref3Gjz2hU/rE2lmpuLfaDhfdg04grKKQZh1arcdXr1u
	 8XffaTzYEOj52jFEyiyAJ9n81RDu80HuoIo9ErvVJcQL3eFLOz2odyM7p/EKwTwPpcWQW
	 NGhf5d5S9yhbb70QNfIj6vfW/SgfNzdmMT8/rEbNAgro6q2uNDmnKZiPYhV50+C+NsDDZ
	 ApqDCZJXPJJksyC9VRZrpYfAIzSTtjOp6hOWMyKgY1otCe5jm+Y1i6IK8JOJnAl5EKBjs
	 yIWfcE7KRCgwVzd5KYtdX5SY0tihfRP90CtZ27TJqFpiqitFIeyq6w4Y+msp7QXMcoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796206048;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xnIclJCg1dODuaL5Rb9LtavMvY/G7TkpSjjLxXARS/8=;
	b=gwVZU/lHef/PNBQmQvRCL/a3QIRwOTjRAEFZXvtkj09OM3t7saYqLxzXM4yH0e/utkuh
	 nYVBDO8AuhqmdZe95miBCk3F5rMP36N/0VWYe+ALOCcxyRNTCiyeOB7+R8+sSIF28OivN
	 gEvViBmKoH8iTcRXCHbYId0fJmHr67wnHUx0aEqs1LW9reHM9WxEH8IXtF7dO5hpH+aYz
	 HXf5DbZcKIBVrdihi1l3hd+5NWEULqjTdVGPzuIjFQlqqAf2XKEpkqvlUOwqdWpf6PNbU
	 bA4EFle8YV3TO7d/WGKV7TwXEmU4JeZtSfu7Loswerlp81MWPy65vTKfBQHHFbbqDIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zGEFdZvH;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A7C6606A334
	for <linux-crypto@vger.kernel.org>; Wed,  2 Dec 2026 10:07:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A7C6606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zGEFdZvH
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-490d59c3edaso8783949f8f.1
        for <linux-crypto@vger.kernel.org>; Wed, 02 Dec 2026 02:07:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796206047; x=1796810847; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xnIclJCg1dODuaL5Rb9LtavMvY/G7TkpSjjLxXARS/8=;
        b=zGEFdZvHMg6H1PA0VzzOXfkUpImmBlHqyOQ/lzstSd89QK+tojy2wa5gpw3P5Q6Ghl
         Kxe/PJOlAqjKVpDJUJPXDA8HxIVNgFZJ/1STyDfJRdY8DoomXfT4l3znc49moLDhGnw+
         vkC9skOpI3GvKIS4MLp+7ouQYdffZ24xfWexjCrCoZBKOX+yaId61h1mgl2y2Vg8JJID
         Lf+kkUfMDGi6XxOP5SfVW72tjAhnpdXx3iINggLMZwiWiFHu6jG+RgM3ENkkpNacYgEp
         u4ff9U2ZpHUCtKpY5BdegH82wzfAc+AIyaSgnW3/KDCN7Sdy9ehl5zZpepJT/xT+y9Qj
         uURw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206047; x=1796810847;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xnIclJCg1dODuaL5Rb9LtavMvY/G7TkpSjjLxXARS/8=;
        b=PNkxoycjPqs7vMPhlhRdVAoHhSq7mteNWFphhNVSIdAAfyuOYYgxQprzhevzE+mED/
         PTV+q1M43vioNqXxcxb2kW0+OUcj791dniDQ0Yg9HLxNlJEEjX0u9Q47Kh6+/t21VohE
         eXC6mGgz2W0gDHJlkTquet+Wpi6kDjrFRNIdkCPBfW/gN6EIFTWtehu2rgP3ABIbirO1
         IV7FLAtUqPnNwx8mJs3ZjnXVGevF0ZV48RrWJg98V7HoCl/F6kULSd6s2efAiaPEfJq7
         2PsQgEn6y0l0Iv9OOj46vHyYwNBPgXdzPScMFUmgdvj7MAP9RZAFxipq43bNdukejcGd
         2mtQ==
X-Gm-Message-State: APuU4Z8JaC7paU3mOxte5iK4C71jhnwrPP+Ms7otceBidg2i7bEhRQaP
	6pczfCV9i1pyk8G96Vmwfg6+d0ayZyM9u1ohfuuthHW7/VJf7BhSd25/
X-Gm-Gg: AZFdTZfi5WSKIIP1E8/LQ23Ya6BjfZeIAzBAu9HRKaE+5iIBujpfDM98/cn3xG4AUdg
	d3UzO72OWqxkl4FrfyjrcKopk/hmBy9+GB5EL0667TVYB9jenupF72PuPAH96FM2Gge21T3DcVk
	o+S+z/3xk/bmOrSRsqoBUsgUkVMjz1GxLXVEDTy2Qm+QjpQLBoQWy21b7tjin85K6GL4g8Vzb88
	JJMshNORZLP/sBNDR1u1z68FSvpTuwnvbq08+Jwq0bRDXuIgdlHlaxWEO3a236kVhoccBe41qZB
	4uXAkvpmyRNCx+YOR64zpAvaEAXmiFJ2E4rPI3zqskyC0mIscYmONjAJ/DvJmhP0J4q+sOybR2C
	BTAub3O32K+X7e7HMjw34jJiHohYQYW8iLjNfIGSofwcYsaABgteFFgc1buPxqPmWkwBRPHKQLj
	StRNerPqPnxGvRcTrUUY/8dX1W91FKdvtoUE0ABwQlanqK6WG+UOBr3q8trZ6i93BxDa2qa9pQN
	Up3lE+A0+UCrcOTo1smos/52pVTrvUBmxULbbzFFZFUdMXz22FkyHPkYN1uHD3fThWZdUQwfexw
	BKpJ9vP+vjzOKnGkjeWrCL6fbSQMUkmxSgaVydLPS+d3XMXq9Wa5sibtiDwc+m7d6Jo=
X-Received: by 2002:a5d:5f92:0:b0:498:364d:7509 with SMTP id ffacd0b85a97d-4aa590a4fd2mr88592864f8f.24.1796206046574;
        Wed, 02 Dec 2026 02:07:26 -0800 (PST)
Received: from localhost.localdomain ([79.117.198.103])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6a67fe75sm87617495f8f.24.2026.12.02.02.07.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:07:25 -0800 (PST)
From: Jose Nieto <jnieto.alaber@gmail.com>
To: Corentin Labbe <clabbe@baylibre.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S . Miller" <davem@davemloft.net>
Cc: linux-crypto@vger.kernel.org,
	linux-amlogic@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Alexey Romanov <romanov.alexey2000@gmail.com>,
	Jose Nieto <jnieto.alaber@gmail.com>
Subject: [PATCH v15 02/35] dt-bindings: crypto: amlogic,gxl-crypto: support new SoC's
Date: Wed,  2 Dec 2026 11:06:41 +0100
Message-ID: <20261202100714.115460-3-jnieto.alaber@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261202100714.115460-1-jnieto.alaber@gmail.com>
References: <20261202100714.115460-1-jnieto.alaber@gmail.com>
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

From: Alexey Romanov <romanov.alexey2000@gmail.com>

Now crypto module available at G12A/G12B/S4/A1/SM1/AXG.

1. Add new compatibles:
  - amlogic,g12a-crypto
  - amlogic,axg-crypto
  - amlogic,a1-crypto
  - amlogic,s4-crypto (uses a1-crypto as fallback)

Difference between this compatibles:
 * Different registers offset and the number of setup descriptors.
 * GXL doesn't support hashing like the others.
 * G12A/B and A1/S4 crypto HW don't support 192 AES key.
 * GXL, G12A/B and AXG require a reverse IV key before processing.

2. Add power-domains in schema, which is required only for A1.
This is specific vendor design: in old SoC's power domain for
crypto HW was not configurable, but in A1-series it is configurable.

Signed-off-by: Alexey Romanov <romanov.alexey2000@gmail.com>
Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
Signed-off-by: Jose Nieto <jnieto.alaber@gmail.com>
---
 .../bindings/crypto/amlogic,gxl-crypto.yaml   | 24 +++++++++++++++++--
 1 file changed, 22 insertions(+), 2 deletions(-)

diff --git a/Documentation/devicetree/bindings/crypto/amlogic,gxl-crypto.yaml b/Documentation/devicetree/bindings/crypto/amlogic,gxl-crypto.yaml
index fdc39797a2a9..106a9d1fed69 100644
--- a/Documentation/devicetree/bindings/crypto/amlogic,gxl-crypto.yaml
+++ b/Documentation/devicetree/bindings/crypto/amlogic,gxl-crypto.yaml
@@ -11,8 +11,16 @@ maintainers:
 
 properties:
   compatible:
-    items:
-      - const: amlogic,gxl-crypto
+    oneOf:
+      - items:
+          - enum:
+              - amlogic,s4-crypto
+          - const: amlogic,a1-crypto
+      - enum:
+          - amlogic,gxl-crypto
+          - amlogic,axg-crypto
+          - amlogic,g12a-crypto
+          - amlogic,a1-crypto
 
   reg:
     maxItems: 1
@@ -24,12 +32,24 @@ properties:
   clocks:
     maxItems: 1
 
+  power-domains:
+    maxItems: 1
+
 required:
   - compatible
   - reg
   - interrupts
   - clocks
 
+allOf:
+  - if:
+      properties:
+        compatible:
+          const: amlogic,a1-crypto
+    then:
+      required:
+        - power-domains
+
 additionalProperties: false
 
 examples:
-- 
2.47.3

