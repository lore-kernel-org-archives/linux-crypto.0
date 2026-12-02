Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796206249;
	b=5doxp8zl1C7yc834DuHTanA+c7CtWMirexxBo5PUC+U+wW/1La15PCv8cTegmKhvAChy
	 gs/VKTHSrytoiaUP90y60ZJLiL06WTTfnpMJjJS088/hlJguxMLpbsw+m3wJ0EQUrE0Ir
	 bl58BT8mMnUYvPf2j2drhJte61aV2h7CL9W2zk2ozMun53rfRt643xRFsMYg8WzPsM+Et
	 ajWIqXqgWKLjzT5s7AAhdazrEDFHooRLMdMDw8Xadd88t7YAw0empDI4/MJeIh92dK/+k
	 9/Sm8KTFVBXE9c4oRLrXfNN2JRZAzBvi1hOHRWe0sRnICci+VxLxs9vvclCQLy9mGaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796206249;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=PYfXYYSkhwX9V584WdGQVip/bOM7000B41l6RGF+SDI=;
	b=sgQRcxdYXLL/ppH3nicoV8Vv6U2B+nJUzIZY//wKnae2+arZRTwHTyi6veN/MepvJHUr
	 81wbTx85lSbfF9uigbRipwqAS0iR35zl1P7tQ4SrZzILqgX33lwJ3GWSySg2KQZjouoR2
	 bm/CtS49VP4yRGXqPLa1aVRUTHFKZ0Q1GXmatw0MI82aQuguYr26gAExutnXcsRkYNMLY
	 9mibvsoRAzmBh0hsM1ofVj6OxI3ce0epd1oup4fu/r/ybzLijuB0+pvrmRPl8FCJPv2Fh
	 5N1dsOQNp3ntdVtopG0m1n0p1iZrF9NyooBBZ6z1x1o4ZdUnpFRCidknPBKpBSq+ftg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R6BrsLLF;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7476B606A32F
	for <linux-crypto@vger.kernel.org>; Wed,  2 Dec 2026 10:10:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7476B606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R6BrsLLF
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bb70074ab2so134288625e9.0
        for <linux-crypto@vger.kernel.org>; Wed, 02 Dec 2026 02:10:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796206248; x=1796811048; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PYfXYYSkhwX9V584WdGQVip/bOM7000B41l6RGF+SDI=;
        b=R6BrsLLFDkDGMPQcThDkSeNC2DfgWasY4E3HcuJkgNyAId6vFYOrh0u0ViFMEn38zx
         eMXJ0fDPRka+gvebPlUlc0tGNT0haseTS4Rb5XVE8qJ7y0QYTuPFuohZINApzw4pGm4k
         yYZzt3u6GXgghwLIpvBf46VE7chQ7hPEKyXhZW7OiQVwe0W9or2nd4ud3kf2ONm1gW9Q
         kUc/FwMPLDRjdjMKOw+z1w7pWdZx3dGeBlEYpjIuY75YtB1oymcl/9VhNy9IJZzWnkVu
         9tmDb1TBBgaLng5ZXWSbppoyr/mpgf98M08tvfP7mGYhc7ZExq8adIcP17dzOr6bWD9K
         lM6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206248; x=1796811048;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PYfXYYSkhwX9V584WdGQVip/bOM7000B41l6RGF+SDI=;
        b=EJ0AKyZY3P3gpuIQylTBPft7/bA5D7fQfM6UgqjH7xzk4nqBE56QLa7UK3TPU1XYNj
         VRqNJC5bhbBqCx5uHOne+MeTPRvZLuz/S2KeSxDklJGGF1TsX2IZZGt6EvAobeRY/ckU
         5/Qla0csQjWGERlbOUWHgVijXv1zL+SdjA2mKHGfoLkhnQBK0la1m+eZfYL0WT1S+bCw
         BakG1NIv+rfzFHTJYUjQmKdK0K1HLzgJwaTdGGY44mVbsxhNfGXqmSuTYNcKZikqpCXD
         94VIuPsVa5IPh1/12R9aWJTEjianIY2XFbYY2gJUOVegXaSddgqvH6VZea+wlKFCuIog
         +yCg==
X-Gm-Message-State: APuU4Z/tu0jp8/0FchYD3VRqIUrlHqrgxue/ZeELL02iZ7oJIw3/Ozp1
	evMi/QBS5bR/GfclLzTBLFE5o6KIDk6Qx87d6qYgOmXddaJXG4A50uSx
X-Gm-Gg: AZFdTZcH1At7bde4xEd6T5aaY6DAn8CpXRyaMMBlAi0KrNFmUaa0NNodCmfQ4DbfPGO
	fJCSBstR0xHFsXTHGcAoweLcDrUwY4FqX/6OzoYE4XMy5fftQcAdiRVid0QT6Pelx5xiXyevDEH
	RDHhgbuxkUTimS1jJI3y0iN4i9YzwuIVbJwzWgIEKCrx6VucNUDJPMZlWAwGm4/eDa3npFTu6hF
	oAWBsEbVAIFsFFXS842CrAIprmpjxQAdT5Qnu+vflgEfl2W4ij9LX1hBUlYkXKYeYPOOMSWll4i
	r47XejvTRwyZK9I1k44z24s6NRqBEagfegIu8FGOHAdrEL+mp5/GwBr1GfNddW1zYGkW5Ll+Iqx
	Py50ZOR2xnvY+BuBjQ7/uOv25VgqfsJy7QgiHuM8D33E1T+9yr1gpbEHAMGDy67Rci7ncXiFd56
	+uFRA2PToPTF7+21ZhaZanSoD6zkBeKCNf/eywU9lv38w7D56aiFURt424Nar/+dabYIAf7ByWm
	wkpIUndRLBgJ7mTo4yjhbLWx+R/VCucUBafdsRasZHni5bT9BmNTz+hwEHhoW7PVEhMwcc7ec++
	PBkqCA+B7QW1kaXXnOl3znU5rUg7pFQDJlH4wxnDTSMxn4dKIwsN2XbwAgebVAtRa9c=
X-Received: by 2002:a05:600c:46cc:b0:4bb:6f41:399f with SMTP id 5b1f17b1804b1-4bb888236a3mr822567665e9.24.1796206247843;
        Wed, 02 Dec 2026 02:10:47 -0800 (PST)
Received: from localhost.localdomain ([79.117.198.103])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88402ce9sm899268965e9.0.2026.12.02.02.10.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:10:45 -0800 (PST)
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
Subject: [PATCH v15 23/35] arm64: dts: amlogic: s4: add crypto node
Date: Wed,  2 Dec 2026 11:10:24 +0100
Message-ID: <20261202101036.116145-3-jnieto.alaber@gmail.com>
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

This patch adds a crypto node declaration for Amlogic S4-series.
With the Amlogic crypto driver we can use HW implementation
of SHA1/224/256 and AES algo.

Signed-off-by: Alexey Romanov <romanov.alexey2000@gmail.com>
Signed-off-by: Jose Nieto <jnieto.alaber@gmail.com>
---
 arch/arm64/boot/dts/amlogic/meson-s4.dtsi | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/arch/arm64/boot/dts/amlogic/meson-s4.dtsi b/arch/arm64/boot/dts/amlogic/meson-s4.dtsi
index 2a6fbd530836..de173f40e15e 100644
--- a/arch/arm64/boot/dts/amlogic/meson-s4.dtsi
+++ b/arch/arm64/boot/dts/amlogic/meson-s4.dtsi
@@ -71,6 +71,12 @@ xtal: xtal-clk {
 		#clock-cells = <0>;
 	};
 
+	clk81: clk81 {
+		compatible = "fixed-clock";
+		#clock-cells = <0>;
+		clock-frequency = <166000000>;
+	};
+
 	firmware {
 		sm: secure-monitor {
 			compatible = "amlogic,meson-gxbb-sm";
@@ -621,6 +627,13 @@ mux {
 
 			};
 
+			crypto: crypto@440400 {
+				compatible = "amlogic,s4-crypto", "amlogic,a1-crypto";
+				reg = <0x0 0x440400 0x0 0x48>;
+				interrupts = <GIC_SPI 24 IRQ_TYPE_EDGE_RISING>;
+				clocks = <&clk81>;
+			};
+
 			gpio_intc: interrupt-controller@4080 {
 				compatible = "amlogic,meson-s4-gpio-intc",
 					     "amlogic,meson-gpio-intc";
-- 
2.47.3

