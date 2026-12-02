Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796206246;
	b=3tjqEs1nXsw4+JKaLjNC/Le45wF9QyeFg8FETACbiU0S0nPOVfAhK7AkQZMJQORz1Q26
	 gLZazDw+nHhJk8jstSXNfc2tmy5tiZ8SwF8YSm8d5fMGBHk2DnuUtvvm0C/CULF2x0nSj
	 gR6AfI0U9gPYiYrEYeSFcGzQZUuCfoJRKHIGZB+hJ0cmZYekM6vTiXd1EQewb4k/gbuJs
	 hwBuGnufZk5re7r4obhGPvpAjH6/STHGbiTP41TciE59nfd5DO2fVKN813vMW9VehtAwl
	 4A5TLD1DlYeOg4k/STMBhAeYTIhoJz6YxN3W9TMC5bge7kuPR4PUJsJKVGEkD3m5+/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796206246;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pyKRH/Wlck9aJwsEtwsvlEooASCStzVymjlED3jQWl4=;
	b=MWtYe7507DR5EWzARaZOe6rmb7Q/vzG5JT0PVft/35W9PfwN5IR4x+IyUKnM2RpPA/Ny
	 TYnW8gUqVPTZEm+N+EJD/T3Ae6IBKmPanknvTJpUMi+vbUSCwKzwAGNugA5Cls1W0X499
	 R7CzA3Hvu9sdVPwM0HCudFNcVQksYxt4xsSC+NjMDHxJzRSTyplJnkby/dMAYJqXhnGMi
	 3OtKVdKfIeV/1LD3A839X5EVj6543N+qSJwJSMW4R7bjK2WpBcC+fLTHFxKPL5bOgi060
	 n6f/rjKgdyMg4Z1A+AvzRHoV3LgaNiKMj5lMPT5MTbwDbz8KnuIdyNms46WKPvPIqAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OZZH4y+Q;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90D6E606A339
	for <linux-crypto@vger.kernel.org>; Wed,  2 Dec 2026 10:10:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90D6E606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OZZH4y+Q
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bb606491faso66057525e9.3
        for <linux-crypto@vger.kernel.org>; Wed, 02 Dec 2026 02:10:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796206245; x=1796811045; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pyKRH/Wlck9aJwsEtwsvlEooASCStzVymjlED3jQWl4=;
        b=OZZH4y+Qx/o+ERV4xBuVU3nxYJyAgX9j4v6dTadhN8vgtrpBNHBOztgxXx2E24WxHy
         1VMNZHqKBQxnVYlbKmrt1CubksBHwZ3u1rE0kV1M++0dlI6fnVAnCYU4mQDK/PyxOdLd
         D2Mw1l7k+8C6GoJ8vANt928lrkqvd4TinEG3GpV6F7ErycePWDdNDgrZw0nHJiYENt8H
         dQxFcZwYmZn9vj6nEPVXlxelfSFTcok9Weo7+mTwf1hMuPcxC4EwZfBa5lWZ0805T9s+
         x7++ICMgtStzrBP6swNTkj9npwe1rCePT40HtfGFtCUlmgCz0dnnFQVFP1RLzgEBHPDx
         Vz+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206245; x=1796811045;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pyKRH/Wlck9aJwsEtwsvlEooASCStzVymjlED3jQWl4=;
        b=LtdOs0Zo0wSoaDv+woFVmLpJkM5V/22Zkd4adlzJjE64gMQqwGMPXDNIWSaHrwBS2R
         TEAXyj8q+BCT/oSeFUOLiZsWkRcHw66hg8aBNtucm15SwZItPqD7tnrHRb9bgHdhjX97
         2MbhLxax+OrCJ7EY8nrLdIX5StlIi3LkQJ2gpewV7pcRzYYylEM/2NTDnljph9Dz/YVj
         nj1CSG0IsNu9z0hXeuFpepXTDOuq6DBApTQNxBoOSY6VDtGu6EmIrmK9edS2d7zYos0R
         ND9WDcI/EnAE0lyK5uhbpiCmqWHB6qOYfqA05ghOW+cBUkfxhFrA5GMnxxoJWoUQsCGW
         R0UA==
X-Gm-Message-State: APuU4Z/YGmEuwGSyvqzRD2/xoB5j0hHJfhP8KXcgJNJYKSzG6XYgfhMh
	1OEJ4bqPXH54QmEc6rLFT6ggH38wSQ+o1QjwLA1lisTOnq8vMWGpFGM5
X-Gm-Gg: AZFdTZcZ2j3QJ7oMa2uskSyb/LwFdYW23TrAsAP3N0rPc/9MpRvgs7fwURuqV+aoHH+
	VjRGPSMHlnEkrEjnhiS5yfmiVLq+VJoo3AETedbiUn/PlUfjHbJuqMB10VvSsgEp90XGAV1qm41
	nHDerdHmXyWdi9QE7l0xsKmQ+WXfp9SAdgel+nqpmvlrT18QhpfT1LLacfwLgdQwz1e2M/X1mb1
	hKaTOte2QKO35KYRmY52+52TmCCk76pqagFR9n2OELqdUbbNOZRSMfNx/5FpFVrOlxg60tad+Aw
	wNeUuauZoFEn5on/tPDSEGt41ggrkSNbiJ8NFd2Io9+pJrvbhAQR7LZTYjw+3CYVOTzmmmUM/VM
	AmXCzPQu+m4JUClUTjP0A9mdKuBXN+hb/es1WZIDs9Ga6Llps8UoQiykF54WuKYNlGspHfLOx1K
	9ZLRb5nLlcBXY+FKwZm+AL4d7oegl6mTF2q5dME0orHjcQpgBX7LEk8lOxm/YxdiOur2q7ZQgWu
	i2BRMNgwi6nK/nWYd1aU3860ji96UatCs7wZ8yvpzhFEAUUou0YEh1ZlUVuxw48F3hILdhaSTWb
	4GDZWYX2I761MYR1vDyG7Ia1sVzdGtXBKs/ey3WhFnMNtA==
X-Received: by 2002:a05:600c:674b:b0:4b2:61e5:b2f4 with SMTP id 5b1f17b1804b1-4bb8880f25cmr726583725e9.11.1796206244892;
        Wed, 02 Dec 2026 02:10:44 -0800 (PST)
Received: from localhost.localdomain ([79.117.198.103])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88402ce9sm899268965e9.0.2026.12.02.02.10.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:10:43 -0800 (PST)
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
Subject: [PATCH v15 22/35] arm64: dts: amlogic: a1: add crypto node
Date: Wed,  2 Dec 2026 11:10:23 +0100
Message-ID: <20261202101036.116145-2-jnieto.alaber@gmail.com>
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
 arch/arm64/boot/dts/amlogic/meson-a1.dtsi | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/arch/arm64/boot/dts/amlogic/meson-a1.dtsi b/arch/arm64/boot/dts/amlogic/meson-a1.dtsi
index 6f6a6145cba1..396260b7b398 100644
--- a/arch/arm64/boot/dts/amlogic/meson-a1.dtsi
+++ b/arch/arm64/boot/dts/amlogic/meson-a1.dtsi
@@ -686,6 +686,14 @@ sd_emmc: mmc@10000 {
 				assigned-clocks = <&clkc_periphs CLKID_SD_EMMC>;
 				assigned-clock-rates = <24000000>;
 			};
+
+			crypto: crypto@6000 {
+				compatible = "amlogic,a1-crypto";
+				reg = <0x0 0x6000 0x0 0x48>;
+				interrupts = <GIC_SPI 120 IRQ_TYPE_EDGE_RISING>;
+				clocks = <&clk81>;
+				power-domains = <&pwrc PWRC_DMA_ID>;
+			};
 		};
 
 		usb: usb@fe004400 {
@@ -767,4 +775,10 @@ xtal: xtal-clk {
 		clock-output-names = "xtal";
 		#clock-cells = <0>;
 	};
+
+	clk81: clk81 {
+		compatible = "fixed-clock";
+		#clock-cells = <0>;
+		clock-frequency = <64000000>;
+	};
 };
-- 
2.47.3

