Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796206261;
	b=AyiO2+aDGfh9EbWIVcgXWu5C30qGFm9gL/lazJC0W6wJVviunngpZBFA6t5jPME2axhb
	 MJf2Aey5dDPhkx+ByiRvLt1/36zNoQwupu273h9r56e2sDZlqgQA14FzBjX6fWVIXHwQG
	 gc+/4xtrg3uis5XLgZO/VtOjvSEGRljOLNYGaMV1GlDVNvr3j+aDtQMEbjNHIUMNoM6H5
	 oB+Je4jm3MCbT8LZbBOUNLxq+s0Q6PHkqDpQMZoH++0JpxeHY1AFR5GX0rDgrKvvQE+nc
	 Ia9t/yRy0CMhC/jvINkGQvZ0hqm+L0ykEdw0EjZxCm6aHLSi5U0U69ZMfTnty8ynDaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796206261;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Gs/a4DDZkULpkfxaE5kGJ7kgjNQPkZBpTJ4KeEOsPSI=;
	b=v7CFqVunZ3eRcl5CnpugkTE34TUmimZ0Dg6Sn90x11uzcjgY6iZyy5NXsLU3yuQddRGd
	 f4fGfBKxu3YI0tISP8RS9ewKS3IGrpgq0hWf/464jiZnW6fHET01YHoAkA1zlb34Qzh1n
	 +pxeCgw/fw6/LdvSOc7Jt/GouFMUwn6rb8O/5sI+eVxjAtLVoIkiV75cHurtONchBcZsE
	 pfgdJ56oWhN+I18iU9V52dGGRuo6HKNecbUmlDQi9Z9Te5iXhc44QwJx32CSqy/Ltm6za
	 03Owc/KLG6JjfifAD4KCYA2gOTg9v6xMy3iUDV6cp10BR3dE79+ngUj4lW3Qa6bVupA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jSPXHaeL;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB29260A2620
	for <linux-crypto@vger.kernel.org>; Wed,  2 Dec 2026 10:11:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB29260A2620
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jSPXHaeL
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4c4b8e58cfeso2481800f8f.3
        for <linux-crypto@vger.kernel.org>; Wed, 02 Dec 2026 02:11:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796206259; x=1796811059; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Gs/a4DDZkULpkfxaE5kGJ7kgjNQPkZBpTJ4KeEOsPSI=;
        b=jSPXHaeLtJCvMo1s7SC9TCkf+t2M5AaAC8medPkrBvhlMruNpaHA5amBjLL/SGhV3J
         B9XGcW16RX/OPtW/Bz4ugpGW/oCvv/l3lvlFu9F/gI6bu9rQqbF6eWuOiFLrHy2Jxjzh
         OcwUkt4rX66HcxWlChlKriWfbDRQJYHN60jLJIuDJ/EIhDGuRhjLGbXFjUzUGI6MuNLD
         lw4xReH4J2AsHImiZ7bdUo5SUdhlQYXYohzWj1mrcPJH9Shg/F6PhHrHs+eaGbBDCeTx
         jEO5XFJyI1x8vMTE0CXccU62K5RxH276M34H669tWR4c+zUC184trjIrgRVNlOGzTVrn
         oing==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206259; x=1796811059;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Gs/a4DDZkULpkfxaE5kGJ7kgjNQPkZBpTJ4KeEOsPSI=;
        b=W/qgVx0XpUeppKA7B6sph/MdZWAPPUDqG7jIGOE3stWKo4aS7oavQUGq8MUoI2LSMz
         6fNViT1asrBENiU6ECKG2vc02nlcfkaPbd0WHGw7+L/6cmDtc96B1HQebjez2BF5ovIO
         wOVgxwhygTBbUdMevjnxaSZlOWtG2+/Mhr1LbHJyJqakYul73d/Gz7Uu2I6Mp5lsgc21
         zAsTV3/VGzYYfBmr/+3Pqk3kEyLEZshoJafjE3OK8XoWnZWRmpmUlcBUqW0qhiR2vkiV
         qwz6WEAUGqNlxKu2bHX94LHNYOJ96wE9eLUJ+vjTSTv6fTLjPx9wa1egwDjavC9KIhGR
         ERAA==
X-Gm-Message-State: APuU4Z89q6O97g1Ygu13nytQUnM+pzKDljNHJw3OMv0Slg00lm3CIywM
	g6HS39c9gBsH88kSZtIOr2g6m8rIzc17s1qEFWEYhsVSGlEv8DGOCGKI
X-Gm-Gg: AZFdTZcsmCSyaB0NiLoo5wNyDxd/JNe0IiBlv5rUSOFrQ7r4fn4A8CEHlSZYsDXSs+6
	bJzVOQ9hMuZYn7SJGUa/Xa/Z5WszG/w02Fjfwex9W13jS9yIyiGzZ5Yr7VA9t5uEp3wW6XMRvM/
	EHRUJSJBvPofFb2rLDmO63CZjMGsR+MqbeA3JX1VyLzlsqLU0ten/I3ZO0Xbyl3NaO131IYCEMl
	Xn4f+Uvt/BBbv+mlUtr40H25y46e53NUC7pNjK9dcRNNvyJWWkAQeFuI1LmeqB11V7xxfwPQjF/
	RcBSQEAB98tzerSQChUpo8YxME6UhD4tSOP0r7NaDmvSJEnRzLlCOwj/keXclnUoEWc6e5jPmf+
	kxd4kRBECjaEHEsWwByUiOj3R21Rb4DN3e1altO9dcctJlS67Z4K/4AtrmqkqLLaU95lq3vj7nw
	irzXfMw5y8B0hBLz4hUUfb/++ZlRMRd8gSkz20JRl8KZGdSpGYuIE2RLSEURqUE3fnqtU1lKZoU
	zaezlUVtDoj99L7ZrZGHtAeRl3nfj9/9xwLEgd83HHWx0lFJqMNZkQfLsPiiSEziummF36wVlyr
	aMUmpLHRCegKZ5R9u14e2uD8e31uHRhI5SzEe6u2XHWaIA==
X-Received: by 2002:a05:600c:4e4c:b0:4b6:5dac:b61e with SMTP id 5b1f17b1804b1-4bb88938d2dmr739632405e9.32.1796206258824;
        Wed, 02 Dec 2026 02:10:58 -0800 (PST)
Received: from localhost.localdomain ([79.117.198.103])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88402ce9sm899268965e9.0.2026.12.02.02.10.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:10:57 -0800 (PST)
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
	Conor Dooley <conor+dt@kernel.org>
Subject: [PATCH v15 29/35] arm64: dts: amlogic: use the system clock for A1/S4 crypto
Date: Wed,  2 Dec 2026 11:10:30 +0100
Message-ID: <20261202101036.116145-9-jnieto.alaber@gmail.com>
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

The A1 and S4 crypto engines are clocked by the SoC system bus clock
provided
by the peripheral clock controller.  Use <&clkc_periphs CLKID_SYS> and drop
the synthetic 64/166 MHz clk81 fixed-clock nodes.

Signed-off-by: Jose Nieto <jnieto.alaber@gmail.com>
---
 arch/arm64/boot/dts/amlogic/meson-a1.dtsi | 8 +-------
 arch/arm64/boot/dts/amlogic/meson-s4.dtsi | 8 +-------
 2 files changed, 2 insertions(+), 14 deletions(-)

diff --git a/arch/arm64/boot/dts/amlogic/meson-a1.dtsi b/arch/arm64/boot/dts/amlogic/meson-a1.dtsi
index 396260b7b398..1b064c556c68 100644
--- a/arch/arm64/boot/dts/amlogic/meson-a1.dtsi
+++ b/arch/arm64/boot/dts/amlogic/meson-a1.dtsi
@@ -691,7 +691,7 @@ crypto: crypto@6000 {
 				compatible = "amlogic,a1-crypto";
 				reg = <0x0 0x6000 0x0 0x48>;
 				interrupts = <GIC_SPI 120 IRQ_TYPE_EDGE_RISING>;
-				clocks = <&clk81>;
+				clocks = <&clkc_periphs CLKID_SYS>;
 				power-domains = <&pwrc PWRC_DMA_ID>;
 			};
 		};
@@ -775,10 +775,4 @@ xtal: xtal-clk {
 		clock-output-names = "xtal";
 		#clock-cells = <0>;
 	};
-
-	clk81: clk81 {
-		compatible = "fixed-clock";
-		#clock-cells = <0>;
-		clock-frequency = <64000000>;
-	};
 };
diff --git a/arch/arm64/boot/dts/amlogic/meson-s4.dtsi b/arch/arm64/boot/dts/amlogic/meson-s4.dtsi
index de173f40e15e..c004ab7bbdfd 100644
--- a/arch/arm64/boot/dts/amlogic/meson-s4.dtsi
+++ b/arch/arm64/boot/dts/amlogic/meson-s4.dtsi
@@ -71,12 +71,6 @@ xtal: xtal-clk {
 		#clock-cells = <0>;
 	};
 
-	clk81: clk81 {
-		compatible = "fixed-clock";
-		#clock-cells = <0>;
-		clock-frequency = <166000000>;
-	};
-
 	firmware {
 		sm: secure-monitor {
 			compatible = "amlogic,meson-gxbb-sm";
@@ -631,7 +625,7 @@ crypto: crypto@440400 {
 				compatible = "amlogic,s4-crypto", "amlogic,a1-crypto";
 				reg = <0x0 0x440400 0x0 0x48>;
 				interrupts = <GIC_SPI 24 IRQ_TYPE_EDGE_RISING>;
-				clocks = <&clk81>;
+				clocks = <&clkc_periphs CLKID_SYS>;
 			};
 
 			gpio_intc: interrupt-controller@4080 {
-- 
2.47.3

