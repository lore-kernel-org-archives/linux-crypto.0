Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796206253;
	b=udRHHJzIsxpEgFDsLIPa18+uyEMQOrBS9Tsc1PPBahg07P5nT49PnkTjVCdo6aeimZRz
	 SHD1pNzH/w1t7TXW8ZcW/Rc4yFV/ksafjsVFOWcfdYgfjuzUKTvjh02UFuiku7xvA7AVI
	 JqsFrkHRxUZJ02sPtSS1o24my4joB3c/2kChlFP/vaeXZWOvG1umVWPUuDDX9XSmtVSG1
	 vtJeDlY8Efy5vFWtOev6S6tRnZhVbEI5Ml8HqyqOWzpXDTBjds4hsCcleGTvn3qi7kTw8
	 V+WcrfM2VS+zBLI79y90nt6GS2uNWEtU2ld31LiCjq3HRJ7qwBaHcstIGjjDIEnAi8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796206253;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ChZ/JMCFcZTJqBMEEHrccIrklqSJdnYqQGQzws3XOfI=;
	b=cQNZz4YvTDdaDsyipvAbKJ2XXsXycgJS/f5VOwuYo2nygElRaPLEj+vO5LmBeBp90hOR
	 soq5JxeM61hx3w+WA2lxpyv7qRJt5xILBs/ouTUrziYVVVWTMru0pGUhEklC4H6DxQKDl
	 FI6oABfI8Vsucn3s3MCs6utb+KxVC7l1HE/EKcE7ZXOxEAgAVOX5N+G9v6c1gWzbKfuAp
	 2h2p0lHorvl2IZC3Kp3RW0vfhBHOAi/e1Q9Rved4M+3U/VGxQzTvfQSqh3sk/KtPZVQi0
	 vsAde7jdh49+ovIo/1eDWbnlc7HaGihVPl4fdfVQi7i+SfEKNbNEStFqqOCQ6j5ssng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="clGme/KL";
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22CF8606A69A
	for <linux-crypto@vger.kernel.org>; Wed,  2 Dec 2026 10:10:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22CF8606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=clGme/KL
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so118794935e9.1
        for <linux-crypto@vger.kernel.org>; Wed, 02 Dec 2026 02:10:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796206251; x=1796811051; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ChZ/JMCFcZTJqBMEEHrccIrklqSJdnYqQGQzws3XOfI=;
        b=clGme/KLSDqU4cXp/84rBfeesZeM3sVKyj+YuFOF1tFekpDtp8Dlb/NwupBdFj8Zcb
         Ke9RILfIz1/mQGq32csXRNPGcGp0ZTUF5UlcWlAjqiNZVFcrNB7qDOGVLkYAcwyWwNag
         asAgugTX97UgdUOaEo2S5HK001J2lgiLl2kf7E9DgvouClcmJyXWUYE3W4hKqd5zZ+so
         7+j6syL0kvU+4wqApRvFS17RZkIb44xmoBqjrSqDPXigYKjz3rO+mLxI47oAddr/2AkS
         eM2+wOE6GOfF0rdBdYiocuyHzvnvK5Bsy+1eNO7qgFi1ZeuWsHimk9whnSy029oxVeb3
         khGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206251; x=1796811051;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ChZ/JMCFcZTJqBMEEHrccIrklqSJdnYqQGQzws3XOfI=;
        b=q61w5UFPL6EaMNhyzwcuI8xh3HzbrQkrFYhbsZM/hvOpEugzrSBLdqaSo3YezkV6M+
         h5s1/ezOojurfZtJg0cFhzZBKSTu2a08L5+BWSO1BTUv77JbCNbRckYCmD90rVwNIlLC
         H2wNBVbAsjevpy+UX6hYz5khE/AChrwKZzb8j2c9CjlRPOxlTazwRbogPWosX1fmqBgQ
         kg0sSs/b76tjN7B9r00Z3pkDnQPjM//PFDyYD28VCciJQzbDtZS9Gnyfjbsuvyy+Sw50
         +vR58+jvO/ZJf3AaftMuUDD1KdxYvc8YW3su82gaueQeXze2tk/v8ZJbCU4FTHBuf+xq
         5lUw==
X-Gm-Message-State: APuU4Z/Lm0y/ZdeqXuVhv6/NX/sW8g+Ktd/uCnOaCyrkmR+GxHnJz/6t
	N+19jfu1/th6Bjj4UuUdD5/R569kqO/CEhDzDbSEbm00rjB2Pq6/OvvU
X-Gm-Gg: AZFdTZfdonRAEdJ+/b6S/ocnRcH5S+sO/8IChiuraybisyVWEtxG65Srsnlxk9cPBIa
	vqOCl+pdUHARcQkGRG6TyrfVDFdWAQJCyBWs+xW9deXK8gcUFUUisVFW1c/Ax2xX8cLv0fBv+n8
	ELBJcZs89osrE5P5A5Ec8mNPa06RmOBpB+LKBTZQVjTxQUX3owixpRSyvjQ4QyLwThSRuGDW8qH
	TfkK0XPBO//k+1qHRZJS7OSdkvmHppSZjMdhH5mL0aqEO0mpBbmRaTIrl/zjUXPJWgDULFFwd/J
	XQ7p7IwMz1/JScTkGid2F4odGgboeiZYX4uHRq3FEas/qHphOLK8y7s1UzTGTWwtCZHNviyR2G3
	y0HGlXsZ7oC0pVpaY79ftmCiU0zyB3WqTC12DvkS7P7hyJt6B85J6Tc3DQkAXfg0Z0gtjFepL1F
	UmlSZcRHZZvYw9232b42ornDBqBSChViWkaD1Gc31uemqWRUKUgYvyzwQlBrXoLQz/NIkvTKd65
	Dhzaxuehrnlrkqq4Fe4FLQaROj2Cdq3HTHIJ3IOV2DRnjfC94FvQu9/4hfAvtwGgw/8wSRjOLtH
	UkUFYxC/FZ5TpccjrDu1fSi9AFh7A0E6pHKiSS3O6c9JNQ==
X-Received: by 2002:a05:600c:4e0e:b0:4a1:da58:1ee with SMTP id 5b1f17b1804b1-4bb88938dc9mr829181645e9.31.1796206251468;
        Wed, 02 Dec 2026 02:10:51 -0800 (PST)
Received: from localhost.localdomain ([79.117.198.103])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88402ce9sm899268965e9.0.2026.12.02.02.10.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:10:50 -0800 (PST)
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
Subject: [PATCH v15 25/35] arm64: dts: amlogic: axg: add crypto node
Date: Wed,  2 Dec 2026 11:10:26 +0100
Message-ID: <20261202101036.116145-5-jnieto.alaber@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261202101036.116145-1-jnieto.alaber@gmail.com>
References: <20261202100714.115460-1-jnieto.alaber@gmail.com>
 <20261202101036.116145-1-jnieto.alaber@gmail.com>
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

This patch adds a crypto node declaration. With the
Amlogic crypto driver we can use HW implementation
of SHA1/224/256 and AES algo.

Signed-off-by: Alexey Romanov <romanov.alexey2000@gmail.com>
Signed-off-by: Jose Nieto <jnieto.alaber@gmail.com>
---
 arch/arm64/boot/dts/amlogic/meson-axg.dtsi | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/arch/arm64/boot/dts/amlogic/meson-axg.dtsi b/arch/arm64/boot/dts/amlogic/meson-axg.dtsi
index 5b8ef98f6d03..e755a019b384 100644
--- a/arch/arm64/boot/dts/amlogic/meson-axg.dtsi
+++ b/arch/arm64/boot/dts/amlogic/meson-axg.dtsi
@@ -321,6 +321,13 @@ ethmac: ethernet@ff3f0000 {
 			status = "disabled";
 		};
 
+		crypto: crypto@ff63e000 {
+			compatible = "amlogic,axg-crypto";
+			reg = <0x0 0xff63e000 0x0 0x48>;
+			interrupts = <GIC_SPI 180 IRQ_TYPE_EDGE_RISING>;
+			clocks = <&clkc CLKID_CLK81>;
+		};
+
 		pcie_phy: phy@ff644000 {
 			compatible = "amlogic,axg-pcie-phy";
 			reg = <0x0 0xff644000 0x0 0x1c>;
-- 
2.47.3

