Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796206245;
	b=EuJAYmlLRQXxveYBNKvWRizVdCuUzxhkc0e7NbTnmRYsztL8enXRZy+/ZwZ3HPGWOk5M
	 JPvI7L+Qpke5FlpbHAs+rtruXSZLUEuq69WgkkxktE9DeZU8qwauf5SqInKvSauIl18ZC
	 oFqd7lQNec8n+PUpOMxPD7icbVt9nxg/lYGTlr38zBwrkwL/8Bx+WT+qi9gVEBHU54obP
	 2C6lmEkAvSRAbcdzZZBI/i5YJX9ikVpT82fE3ggFxtiUZkl0bEUP1zY8Kqm5V9Kz7/5KM
	 ps7urubrPLEzj+fBtFCvj3T9eGpWZh7LKizGphsU5SSKbr6Lb/eh04f1fSTtCb/ZQhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796206245;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=WetCINs9vQreDa0SPPdyDVDR5et5VeuCMNibCAFpLac=;
	b=GyFMXyudh4iFZ+Np6I/+xpLoLyWfw4fmU90T4vsDymj8iem8gKh7SibxrBUXMKBAeq/H
	 NyniDKNzYnAKC7WWCNy+8Tg9OSmaSOA2iVzGmXEdStcgNQyI3iFKDiOSBT7dUcCpDi4mq
	 4PSCin8BdT0B/kgfWhoY39jayxphOX8beF82TZqXOhzddjfoIt1fJVAhvGgvtBrlHU5kH
	 MdLkhKjLhuzC4UIahp3AnIgpoNmkF+UROVbM2fq7y2q2rKZ92tIrugcaM04jK6MEGLrbN
	 DM+NYRaMZ5TC++TfpiNB8KIlUTkqk6M5EMoCxy00J9qAgZxNVlmMM9mPEwvbguUKoLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tcZ+eYJg;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF717606A31A
	for <linux-crypto@vger.kernel.org>; Wed,  2 Dec 2026 10:10:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF717606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tcZ+eYJg
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bb55cda775so77732555e9.0
        for <linux-crypto@vger.kernel.org>; Wed, 02 Dec 2026 02:10:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796206243; x=1796811043; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WetCINs9vQreDa0SPPdyDVDR5et5VeuCMNibCAFpLac=;
        b=tcZ+eYJg8Jl103v0XUmkmnedP11vBNz8QyBtVQda5yz9SG+S5pP19Etrt4k2RXE9rP
         FxHg2Ttb/OsmT2kSf6J6mGcnmKdH4ZtZcVDrq3UkV32tVH6nALHWJD8JOOfDR7lKEZIg
         jrH9E5iF1VJD21jDuZBSO5lPUpFFaQ6HVsH4nKfzA2RlbADiWW2eoKeohr90Fki0NG8J
         rj+zrvhK7Xs/Vrdyjkp4MGmlKFRv5uXR7v+kER68lUwmiNPN6NWP2EItPzoGrFw4BGge
         mqPS1IOjeLJgT9kDzx1SsIVYP3a3vDNA8f6W4ubtLtlv52ioHmfFWht0tthNBCVPuDMn
         0C4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206243; x=1796811043;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WetCINs9vQreDa0SPPdyDVDR5et5VeuCMNibCAFpLac=;
        b=yIzHSe6OBkQrRXj1Gl9T1185DvmKXocpwxJzjASZeZJtM3K9MJE2RZHs6/ahILBcEx
         7YeZVeXf9bSP/GZdw7gdx37yzdi9DAjnABUiY2TYj3Z2svQ6t5qkZlY/YrgQmYAOtThy
         x1PCK5MkuQWUw0koJKDKxiNT26EuWGLTROVncgsQXsCKSa96L7onrJeSo+Cr8KM0qfBj
         LmhRLe9YEHNJFETUTylb8uSu+dlvQ5jYT4G0V/n63OcnTGnMcpqP46XudCkVlMj66Roz
         Nuwj2KapIw9Tx7LFvF61n5agpIxSlA1NZYX2F5HmUiOhF0HZVKtl8R6/a0CDOkJ9l+V7
         whCw==
X-Gm-Message-State: APuU4Z8qPlF1yI4OgdCYtICFLcrAmPAOTkkC62CkYYf1GqICjtdwj001
	99B6jMpXqxzcrrZi+iBWixnebi1ZRuuomnz80rd4W7psc9e29uGeq5CH
X-Gm-Gg: AZFdTZe0PVQd1bSeRut8tUi0R2AOzhDPO1dYXUba2zD7yFc68SQfzLp4Ac/DMgdfLb/
	1w+9ywv4Ylqeyi2pqoPnEJSYp8Y4w/ye83eWw2W+ulD+iikrlfMSx589Sokdzfm+66qDOXA31/g
	yAsttFf6fXlZGZs+nDpP2qHrY3gLplAzTlDXZffPAH284e1GMTSISEY3zZi4Dqlr2TEmcPRDVmH
	othLzbEiOuDUBsN3dyIhT0EWAckR48PMRlk9rLtlBdI2A9HYAirlQQz6jfm2VbIYPvYyYSCuN6Q
	12jCc/62zgGVsLKwANXmVsnxMYRnqCR6R0rYbUyRqCZ9UkR0C0lGOi+JKkrtSBis7xJSJeM6Dip
	g8xl+PVusmgJcmI2zAFh1vnoDFzVSIWQXe6qhFrZZrI/qV0yNqiMA7FXxsXvFu5CU6q3kn3Yoyv
	HqXqPHt2Wtxi7SVo2roKMEr02zMQ2alPKnqvNwIvgVmOBOQFN5PtSA0osdlDtO5ESYGB20cTmT2
	aQI/563J3h15UJaeqaps5ujRvnvTNs6haMGAi5A6xBSX+4hp1VGgewYPInJY5BRcApqz3unnr8p
	8PljcnQyrAbyIheTEcJLZHUFjkmeFSLQrN7i0GvddhhV+j9GvB7t0MqQQnuIcsvfOJE=
X-Received: by 2002:a05:600c:5303:b0:4ba:4928:8aec with SMTP id 5b1f17b1804b1-4bb88807d7cmr726701655e9.9.1796206243116;
        Wed, 02 Dec 2026 02:10:43 -0800 (PST)
Received: from localhost.localdomain ([79.117.198.103])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88402ce9sm899268965e9.0.2026.12.02.02.10.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:10:41 -0800 (PST)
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
	Alexey Romanov <romanov.alexey2000@gmail.com>
Subject: [PATCH v15 21/35] arm64: dts: amlogic: gxl: correct crypto node definition
Date: Wed,  2 Dec 2026 11:10:22 +0100
Message-ID: <20261202101036.116145-1-jnieto.alaber@gmail.com>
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

GXL and newer SoC's uses the DMA engine (not blkmv) for crypto HW.
Crypto HW doesn't actually use the blkmv clk. At RTL level, crypto
engine is hard weired to clk81 (CLKID_CLK81). And remove clock-names
field: according to the new dt-binding, it is no longer required.

Also, GXL crypto IP isn't to seconnd interrput line. So we must
remove it from dt-bindings.

Fixes: c4a0457eb858 ("ARM64: dts: amlogic: adds crypto hardware node")
Signed-off-by: Alexey Romanov <romanov.alexey2000@gmail.com>
Signed-off-by: Jose Nieto <jnieto.alaber@gmail.com>
---
 arch/arm64/boot/dts/amlogic/meson-gxl.dtsi | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/arch/arm64/boot/dts/amlogic/meson-gxl.dtsi b/arch/arm64/boot/dts/amlogic/meson-gxl.dtsi
index f257fe3860f7..5d0bffda8f19 100644
--- a/arch/arm64/boot/dts/amlogic/meson-gxl.dtsi
+++ b/arch/arm64/boot/dts/amlogic/meson-gxl.dtsi
@@ -68,10 +68,8 @@ acodec: audio-controller@c8832000 {
 		crypto: crypto@c883e000 {
 			compatible = "amlogic,gxl-crypto";
 			reg = <0x0 0xc883e000 0x0 0x36>;
-			interrupts = <GIC_SPI 188 IRQ_TYPE_EDGE_RISING>,
-				     <GIC_SPI 189 IRQ_TYPE_EDGE_RISING>;
-			clocks = <&clkc CLKID_BLKMV>;
-			clock-names = "blkmv";
+			interrupts = <GIC_SPI 188 IRQ_TYPE_EDGE_RISING>;
+			clocks = <&clkc CLKID_CLK81>;
 			status = "okay";
 		};
 	};
-- 
2.47.3

